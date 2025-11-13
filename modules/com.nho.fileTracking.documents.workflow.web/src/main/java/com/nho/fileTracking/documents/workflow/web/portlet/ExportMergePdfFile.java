package com.nho.fileTracking.documents.workflow.web.portlet;

import com.itextpdf.text.BaseColor;
import com.itextpdf.text.Chunk;
import com.itextpdf.text.Document;
import com.itextpdf.text.Element;
import com.itextpdf.text.Font;
import com.itextpdf.text.Image;
import com.itextpdf.text.PageSize;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.Phrase;
import com.itextpdf.text.Rectangle;
import com.itextpdf.text.pdf.PdfContentByte;
import com.itextpdf.text.pdf.PdfCopy;
import com.itextpdf.text.pdf.PdfPCell;
import com.itextpdf.text.pdf.PdfPTable;
import com.itextpdf.text.pdf.PdfReader;
import com.itextpdf.text.pdf.PdfWriter;
import com.liferay.document.library.kernel.model.DLFileEntry;
import com.liferay.document.library.kernel.model.DLFolder;
import com.liferay.document.library.kernel.service.DLAppServiceUtil;
import com.liferay.document.library.kernel.service.DLFileEntryLocalServiceUtil;
import com.liferay.document.library.kernel.service.DLFolderLocalServiceUtil;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.repository.model.Folder;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.WebKeys;
import com.nho.fileTracking.commons.util.api.ComNhoFileTrackingCommonsUtil;
import com.nho.fileTracking.documents.workflow.web.constants.ComNhoFileTrackingDocumentsWorkflowWebPortletKeys;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.Serializable;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Map;
import java.util.TimeZone;
import java.util.function.BiConsumer;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.apache.commons.io.IOUtils;
import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.ss.usermodel.WorkbookFactory;
import org.apache.poi.xwpf.usermodel.XWPFDocument;
import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(
    immediate = true,
    property = {
        "javax.portlet.name=" + ComNhoFileTrackingDocumentsWorkflowWebPortletKeys.COMNHOFILETRACKINGDOCUMENTSWORKFLOWWEB,
        "mvc.command.name=export/file"
    },
    service = MVCResourceCommand.class
)
public class ExportMergePdfFile implements MVCResourceCommand {

    private static final Log _log = LogFactoryUtil.getLog(ExportMergePdfFile.class);

    @Reference
    ComNhoFileTrackingCommonsUtil comNhoFileTrackingCommonsUtil;

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {
    	ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);


        long folderId = ParamUtil.getLong(resourceRequest, "folderId");

        try {
            DLFolder dlFolder = DLFolderLocalServiceUtil.getDLFolder(folderId);
            String folderName = dlFolder.getName();
            String pdfFileName = folderName + ".pdf";

            resourceResponse.setContentType("application/pdf");
            resourceResponse.setProperty("Content-Disposition", "attachment; filename=\"" + pdfFileName + "\"");

            // Step 1: Create the initial merged PDF (cover + comments + documents)
            ByteArrayOutputStream initialMergedStream = new ByteArrayOutputStream();
            Document document = new Document();
            PdfCopy copy = new PdfCopy(document, initialMergedStream);
            document.open();

            int currentPage = 1;

            //  Cover Page
            PdfReader coverPage = createCoverPage(dlFolder,themeDisplay);
            copy.addDocument(coverPage);
            currentPage += coverPage.getNumberOfPages();
            coverPage.close();

            //  Comments Page
            PdfReader commentsPage = createCommentsPage(resourceRequest, folderId);
            copy.addDocument(commentsPage);
            currentPage += commentsPage.getNumberOfPages();
            commentsPage.close();

            //  Merge all docs & collect index info
            List<String[]> indexData = addAllDocumentsToMergedPDF(copy, folderId, currentPage);

            document.close();

            // Step 2: Create the index page separately
            PdfReader indexPage = createIndexPage(indexData);

            // Step 3: Reorder pages → insert index page at 3rd position
            ByteArrayOutputStream finalPdfStream = new ByteArrayOutputStream();
            PdfReader mergedReader = new PdfReader(initialMergedStream.toByteArray());
            Document finalDoc = new Document();
            PdfCopy reorderedCopy = new PdfCopy(finalDoc, finalPdfStream);
            finalDoc.open();

            // Page 1: Cover
            reorderedCopy.addPage(reorderedCopy.getImportedPage(mergedReader, 1));

            // Page 2: Comments
            if (mergedReader.getNumberOfPages() >= 2) {
                reorderedCopy.addPage(reorderedCopy.getImportedPage(mergedReader, 2));
            }

            // Page 3: Index
            reorderedCopy.addDocument(indexPage);

            // Remaining pages (documents)
            for (int i = 3; i <= mergedReader.getNumberOfPages(); i++) {
                reorderedCopy.addPage(reorderedCopy.getImportedPage(mergedReader, i));
            }

            finalDoc.close();
            mergedReader.close();
            indexPage.close();

            // Step 4: Write final merged PDF
            byte[] pdfBytes = finalPdfStream.toByteArray();
            try (OutputStream out = resourceResponse.getPortletOutputStream()) {
                out.write(pdfBytes);
            }

        } catch (Exception e) {
            _log.error("Error generating merged PDF: ", e);
        }

        return false;
    }



    // ---------------------- COVER PAGE -------------------------
    private PdfReader createCoverPage(DLFolder folder, ThemeDisplay themeDisplay) throws Exception {
        _log.info("Creating professional cover page for folderId: " + folder.getFolderId());

        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        Document doc = new Document(PageSize.A4, 50, 50, 50, 50);
        PdfWriter writer = PdfWriter.getInstance(doc, baos);
        doc.open();

        // ---------------- Draw border around page ----------------
        PdfContentByte canvas = writer.getDirectContent();
        Rectangle rect = new Rectangle(doc.getPageSize());
        rect.setBorder(Rectangle.BOX);
        rect.setBorderWidth(3);
        rect.setBorderColor(new BaseColor(0, 51, 102)); // navy
        rect.setUseVariableBorders(true);
        rect.setLeft(20);
        rect.setRight(doc.getPageSize().getWidth() - 20);
        rect.setTop(doc.getPageSize().getHeight() - 20);
        rect.setBottom(20);
        canvas.rectangle(rect);

        // ---------------- Logo ----------------
        try {
            String serverBaseURL = themeDisplay.getPortalURL();
            String logoPath = "/documents/d/guest/nho-logo-1-1?download=true";
            java.net.URL logoURL = new java.net.URL(serverBaseURL + logoPath);
            InputStream logoStream = logoURL.openStream();
            Image logo = Image.getInstance(IOUtils.toByteArray(logoStream));
            logo.scaleToFit(120, 120);
            logo.setAlignment(Element.ALIGN_CENTER);
            doc.add(logo);
        } catch (Exception e) {
            _log.warn("Logo not found, continuing without it.", e);
        }

        doc.add(new Paragraph(" "));

        // ---------------- Title ----------------
        Font titleFont = new Font(Font.FontFamily.TIMES_ROMAN, 26, Font.BOLD, BaseColor.BLACK);
        Paragraph title = new Paragraph(folder.getName().toUpperCase(), titleFont);
        title.setAlignment(Element.ALIGN_CENTER);
        doc.add(title);

        doc.add(new Paragraph(" "));

        // ---------------- Folder Details ----------------
        Font labelFont = new Font(Font.FontFamily.TIMES_ROMAN, 14, Font.BOLD, new BaseColor(0, 51, 102));
        Font valueFont = new Font(Font.FontFamily.TIMES_ROMAN, 14, Font.ITALIC, BaseColor.DARK_GRAY);

        Map<String, Serializable> expandoAttributes = folder.getExpandoBridge().getAttributes();

        // Helper to add paragraph line
        BiConsumer<String, String> addLine = (label, value) -> {
            try {
                Paragraph p = new Paragraph();
                p.setSpacingBefore(5f);
                p.setSpacingAfter(5f);
                p.add(new Chunk(label + ": ", labelFont));
                p.add(new Chunk(value != null ? value : "", valueFont));
                doc.add(p);
            } catch (Exception e) {
                _log.warn("Failed to add paragraph line: " + label, e);
            }
        };

        addLine.accept("File Name", folder.getName());

        if (expandoAttributes != null && expandoAttributes.containsKey("fileType")) {
            addLine.accept("File Type", expandoAttributes.get("fileType").toString());
        }

        if (expandoAttributes != null && expandoAttributes.containsKey("relatedTo")) {
            try {
                String relatedToValue = expandoAttributes.get("relatedTo").toString();

                // Split by comma (handle both single and multiple)
                String[] relatedIds = relatedToValue.split(",");

                StringBuilder relatedNames = new StringBuilder();

                for (String idStr : relatedIds) {
                    idStr = idStr.trim();
                    if (!idStr.isEmpty()) {
                        try {
                            long folderId = Long.parseLong(idStr);
                            DLFolder folder1 = DLFolderLocalServiceUtil.getDLFolder(folderId);
                            relatedNames.append(folder1.getName()).append(", ");
                        } catch (Exception innerEx) {
                            _log.warn("Invalid related folder ID: " + idStr, innerEx);
                        }
                    }
                }

                // Remove trailing comma if present
                if (relatedNames.length() > 0) {
                    relatedNames.setLength(relatedNames.length() - 2);
                    addLine.accept("Related File", relatedNames.toString());
                } else {
                    addLine.accept("Related File", "N/A");
                }

            } catch (Exception e) {
                addLine.accept("Related File", "N/A");
                _log.warn("Failed to fetch related folder(s)", e);
            }
        }

        addLine.accept("Description", folder.getDescription());
        addLine.accept("Created By", folder.getUserName());

        // ---------------- Created Date in IST ----------------
        Date createDate = folder.getCreateDate();
        String formattedDate = "";
        if (createDate != null) {
            SimpleDateFormat istFormat = new SimpleDateFormat("dd-MMM-yyyy HH:mm");
            istFormat.setTimeZone(TimeZone.getTimeZone("Asia/Kolkata")); // IST
            formattedDate = istFormat.format(createDate);
        }
        addLine.accept("Created Date", formattedDate);

        // ---------------- Footer ----------------
        Paragraph footer = new Paragraph(
            "Generated by NHO System",
            new Font(Font.FontFamily.TIMES_ROMAN, 12, Font.ITALIC, BaseColor.DARK_GRAY)
        );
        footer.setAlignment(Element.ALIGN_CENTER);
        footer.setSpacingBefore(50f);
        doc.add(footer);

        doc.close();
        return new PdfReader(baos.toByteArray());
    }

    // ---------------------- COMMENTS PAGE -------------------------
    private PdfReader createCommentsPage(ResourceRequest resourceRequest, long folderId) throws Exception {
        _log.info("Creating professional comments page for folderId: " + folderId);

        // Fetch all comments and filter by folderId
        JSONArray allComments = comNhoFileTrackingCommonsUtil.getApi(
                resourceRequest,
                comNhoFileTrackingCommonsUtil.constantsUtil("comment")
        );

        JSONArray folderComments = JSONFactoryUtil.createJSONArray();
        for (int i = 0; i < allComments.length(); i++) {
            JSONObject commentObj = allComments.getJSONObject(i);
            if (commentObj.getLong("folderId") == folderId) {
                folderComments.put(commentObj);
            }
        }

        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        Document doc = new Document(PageSize.A4, 50, 50, 50, 50);
        PdfWriter writer = PdfWriter.getInstance(doc, baos);
        doc.open();

        // ---------------- Border ----------------
        PdfContentByte canvas = writer.getDirectContent();
        Rectangle rect = new Rectangle(doc.getPageSize());
        rect.setBorder(Rectangle.BOX);
        rect.setBorderWidth(3);
        rect.setBorderColor(new BaseColor(0, 51, 102)); // navy blue
        rect.setUseVariableBorders(true);
        rect.setLeft(20);
        rect.setRight(doc.getPageSize().getWidth() - 20);
        rect.setTop(doc.getPageSize().getHeight() - 20);
        rect.setBottom(20);
        canvas.rectangle(rect);

        // ---------------- Title ----------------
        Font titleFont = new Font(Font.FontFamily.TIMES_ROMAN, 22, Font.BOLD, BaseColor.WHITE);
        PdfPTable titleTable = new PdfPTable(1);
        titleTable.setWidthPercentage(100);
        PdfPCell titleCell = new PdfPCell(new Phrase("NOTE SHEET", titleFont));
        titleCell.setBackgroundColor(new BaseColor(0, 51, 102)); // navy
        titleCell.setPadding(12);
        titleCell.setHorizontalAlignment(Element.ALIGN_CENTER);
        titleCell.setBorderWidth(0);
        titleTable.addCell(titleCell);
        doc.add(titleTable);

        doc.add(new Paragraph(" ")); // spacing

        // ---------------- Comments as Paragraphs ----------------
        Font labelFont = new Font(Font.FontFamily.TIMES_ROMAN, 14, Font.BOLD, new BaseColor(0, 51, 102)); // navy
        Font valueFont = new Font(Font.FontFamily.TIMES_ROMAN, 14, Font.ITALIC, BaseColor.DARK_GRAY);


        if (folderComments.length() == 0) {
            Paragraph p = new Paragraph("No comments found for this file.", valueFont);
            p.setSpacingBefore(10f);
            doc.add(p);
        } else {
            for (int i = 0; i < folderComments.length(); i++) {
                JSONObject comment = folderComments.getJSONObject(i);

                // Comment text
                Paragraph commentText = new Paragraph();
                commentText.setSpacingBefore(10f);
                commentText.add(new Chunk("Comment: ", labelFont));
                commentText.add(new Chunk(comment.getString("commentText"), valueFont));
                doc.add(commentText);

                // Creator and formatted date
                Paragraph creator = new Paragraph();
                creator.add(new Chunk("By: ", labelFont));

                String rawDate = comment.getString("dateCreate");
                String formattedDate = rawDate;

                try {
                    // Parse the UTC date
                    SimpleDateFormat utcFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss");
                    utcFormat.setTimeZone(TimeZone.getTimeZone("UTC"));
                    Date date = utcFormat.parse(rawDate);

                    // Format in IST
                    SimpleDateFormat istFormat = new SimpleDateFormat("dd-MM-yyyy HH:mm:ss");
                    istFormat.setTimeZone(TimeZone.getTimeZone("Asia/Kolkata")); // IST
                    formattedDate = istFormat.format(date);

                } catch (Exception e) {
                    _log.warn("Failed to parse date: " + rawDate, e);
                }


                creator.add(new Chunk(comment.getString("creatorName") + " (" + formattedDate + ")", valueFont));
                doc.add(creator);

                // Signature line
                Paragraph sign = new Paragraph("Signature: __________________________", valueFont);
                sign.setSpacingAfter(15f);
                doc.add(sign);
            }
        }

        // ---------------- Footer ----------------
        Paragraph footer = new Paragraph("Generated by NHO System", new Font(Font.FontFamily.TIMES_ROMAN, 12, Font.ITALIC, BaseColor.DARK_GRAY));
        footer.setAlignment(Element.ALIGN_CENTER);
        footer.setSpacingBefore(50f);
        doc.add(footer);

        doc.close();
        return new PdfReader(baos.toByteArray());
    }


    // ---------------------- MERGE DOCUMENTS -------------------------
    private List<String[]> addAllDocumentsToMergedPDF(PdfCopy copy, long folderId, int startPageNumber) {
        List<String[]> indexData = new ArrayList<>();
        int currentPage = startPageNumber;

        _log.info("Merging all documents from folderId: " + folderId);
        try {
            Folder folder = DLAppServiceUtil.getFolder(folderId);
            List<DLFileEntry> fileEntries = DLFileEntryLocalServiceUtil.getFileEntries(folder.getGroupId(), folderId);

            for (DLFileEntry fileEntry : fileEntries) {
                String fileName = fileEntry.getFileName();
                try (InputStream input = DLFileEntryLocalServiceUtil.getFileAsStream(fileEntry.getFileEntryId(), fileEntry.getVersion())) {

                    ByteArrayOutputStream pdfContentStream;

                    if (fileName.toLowerCase().endsWith(".pdf")) {
                        pdfContentStream = new ByteArrayOutputStream();
                        IOUtils.copy(input, pdfContentStream);

                    } else if (fileName.matches(".*\\.(png|jpg|jpeg)$")) {
                        pdfContentStream = convertImageToPDF(input);

                    } else if (fileName.matches(".*\\.(docx?|xlsx?)$")) {
                        pdfContentStream = convertOfficeToPDF(input, fileName);

                    } else {
                        continue;
                    }

                    byte[] updatedPdf = pdfContentStream.toByteArray();
                    PdfReader reader = new PdfReader(updatedPdf);

                    int pageCount = reader.getNumberOfPages();
                    copy.addDocument(reader);
                    reader.close();

                    int endPage = currentPage + pageCount - 1;
                    indexData.add(new String[] { fileEntry.getTitle(), String.valueOf(currentPage + 1), String.valueOf(endPage + 1) });
                    currentPage = endPage + 1;

                } catch (Exception e) {
                    _log.error("Error processing file: " + fileName, e);
                }
            }

        } catch (Exception e) {
            _log.error("Error fetching folder documents: ", e);
        }

        return indexData;
    }


    // ---------------------- IMAGE TO PDF -------------------------
    private ByteArrayOutputStream convertImageToPDF(InputStream imageStream) throws Exception {
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        Document doc = new Document(PageSize.A4);
        PdfWriter.getInstance(doc, baos);
        doc.open();

        Image img = Image.getInstance(IOUtils.toByteArray(imageStream));
        img.scaleToFit(500, 700);
        img.setAlignment(Element.ALIGN_CENTER);
        doc.add(img);

        doc.close();
        return baos;
    }

    // ---------------------- WORD/EXCEL TO PDF -------------------------
    private ByteArrayOutputStream convertOfficeToPDF(InputStream input, String fileName) throws Exception {
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        Document doc = new Document(PageSize.A4);
        PdfWriter.getInstance(doc, baos);
        doc.open();

        if (fileName.endsWith(".doc") || fileName.endsWith(".docx")) {
            XWPFDocument wordDoc = new XWPFDocument(input);
            for (org.apache.poi.xwpf.usermodel.XWPFParagraph p : wordDoc.getParagraphs()) {
                doc.add(new Paragraph(p.getText()));
            }
            wordDoc.close();
        } else if (fileName.endsWith(".xls") || fileName.endsWith(".xlsx")) {
            Workbook workbook = WorkbookFactory.create(input);
            for (int i = 0; i < workbook.getNumberOfSheets(); i++) {
                Sheet sheet = workbook.getSheetAt(i);
                doc.add(new Paragraph("Sheet: " + sheet.getSheetName(),
                        new Font(Font.FontFamily.HELVETICA, 14, Font.BOLD)));
                for (Row row : sheet) {
                    StringBuilder rowText = new StringBuilder();
                    for (Cell cell : row) {
                        rowText.append(cell.toString()).append("   ");
                    }
                    doc.add(new Paragraph(rowText.toString()));
                }
            }
            workbook.close();
        }

        doc.close();
        return baos;
    }
    
    private PdfReader createIndexPage(List<String[]> indexData) throws Exception {
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        Document doc = new Document(PageSize.A4, 50, 50, 50, 50);
        PdfWriter writer = PdfWriter.getInstance(doc, baos);
        doc.open();

        // ---------------- Draw border ----------------
        PdfContentByte canvas = writer.getDirectContent();
        Rectangle rect = new Rectangle(doc.getPageSize());
        rect.setBorder(Rectangle.BOX);
        rect.setBorderWidth(3);
        rect.setBorderColor(new BaseColor(0, 51, 102)); // navy
        rect.setUseVariableBorders(true);
        rect.setLeft(20);
        rect.setRight(doc.getPageSize().getWidth() - 20);
        rect.setTop(doc.getPageSize().getHeight() - 20);
        rect.setBottom(20);
        canvas.rectangle(rect);

        // ---------------- Title banner ----------------
        Font titleFont = new Font(Font.FontFamily.TIMES_ROMAN, 20, Font.BOLD, BaseColor.WHITE);
        PdfPTable titleTable = new PdfPTable(1);
        titleTable.setWidthPercentage(100);
        PdfPCell titleCell = new PdfPCell(new Phrase("ANNEXURE / TABLE OF CONTENTS", titleFont));
        titleCell.setBackgroundColor(new BaseColor(0, 51, 102)); // navy
        titleCell.setPadding(10);
        titleCell.setHorizontalAlignment(Element.ALIGN_CENTER);
        titleCell.setBorderWidth(0);
        titleTable.addCell(titleCell);
        doc.add(titleTable);

        doc.add(new Paragraph(" "));

        // ---------------- Fonts ----------------
        Font headerFont = new Font(Font.FontFamily.TIMES_ROMAN, 14, Font.BOLD, new BaseColor(0, 51, 102)); // navy
        Font serialFont = new Font(Font.FontFamily.TIMES_ROMAN, 14, Font.BOLD, new BaseColor(0, 51, 102)); // navy
        Font titleFontEntry = new Font(Font.FontFamily.TIMES_ROMAN, 14, Font.NORMAL, BaseColor.DARK_GRAY);
        Font pageFont = new Font(Font.FontFamily.TIMES_ROMAN, 14, Font.ITALIC, BaseColor.DARK_GRAY);

        // ---------------- Table for Index ----------------
        PdfPTable table = new PdfPTable(new float[]{1, 7, 2});
        table.setWidthPercentage(100);
        table.setSpacingBefore(5f);

        // ---------------- Header Row ----------------
        PdfPCell h1 = new PdfPCell(new Phrase("S.No", headerFont));
        h1.setHorizontalAlignment(Element.ALIGN_CENTER);
        h1.setBackgroundColor(new BaseColor(200, 200, 255)); // light blue shade
        table.addCell(h1);

        PdfPCell h2 = new PdfPCell(new Phrase("Title", headerFont));
        h2.setHorizontalAlignment(Element.ALIGN_CENTER);
        h2.setBackgroundColor(new BaseColor(200, 200, 255));
        table.addCell(h2);

        PdfPCell h3 = new PdfPCell(new Phrase("Page No", headerFont));
        h3.setHorizontalAlignment(Element.ALIGN_CENTER);
        h3.setBackgroundColor(new BaseColor(200, 200, 255));
        table.addCell(h3);

        // ---------------- Add index entries ----------------
        for (int i = 0; i < indexData.size(); i++) {
            String[] entry = indexData.get(i);
            String name = entry[0];
            String start = entry[1];
            String end = entry[2];

            PdfPCell serialCell = new PdfPCell(new Phrase(String.valueOf(i + 1), serialFont));
            serialCell.setHorizontalAlignment(Element.ALIGN_CENTER);
            serialCell.setPadding(5);
            table.addCell(serialCell);

            PdfPCell titleCellEntry = new PdfPCell(new Phrase(name, titleFontEntry));
            titleCellEntry.setHorizontalAlignment(Element.ALIGN_LEFT);
            titleCellEntry.setPadding(5);
            table.addCell(titleCellEntry);

            PdfPCell pageCell = new PdfPCell(new Phrase("Page " + start + " - " + end, pageFont));
            pageCell.setHorizontalAlignment(Element.ALIGN_CENTER);
            pageCell.setPadding(5);
            table.addCell(pageCell);
        }

        doc.add(table);

        // ---------------- Footer ----------------
        Paragraph footer = new Paragraph("Generated by NHO System", new Font(Font.FontFamily.TIMES_ROMAN, 12, Font.ITALIC, BaseColor.DARK_GRAY));
        footer.setAlignment(Element.ALIGN_CENTER);
        footer.setSpacingBefore(50f);
        doc.add(footer);

        doc.close();
        return new PdfReader(baos.toByteArray());
    }




}
