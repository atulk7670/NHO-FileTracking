package com.nho.fileTracking.documents.workflow.web.portlet;

import com.liferay.document.library.kernel.model.DLFolder;
import com.liferay.document.library.kernel.service.DLAppServiceUtil;
import com.liferay.document.library.kernel.service.DLFileEntryLocalServiceUtil;
import com.liferay.document.library.kernel.service.DLFolderLocalServiceUtil;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.repository.model.FileEntry;
import com.liferay.portal.kernel.util.ParamUtil;
import com.nho.fileTracking.documents.workflow.web.constants.ComNhoFileTrackingDocumentsWorkflowWebPortletKeys;

import java.io.InputStream;
import java.io.OutputStream;
import java.util.List;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;

@Component(
    immediate = true,
    property = {
        "javax.portlet.name=" + ComNhoFileTrackingDocumentsWorkflowWebPortletKeys.COMNHOFILETRACKINGDOCUMENTSWORKFLOWWEB,
        "mvc.command.name=export/file"
    },
    service = MVCResourceCommand.class
)
public class ExportFileInZip implements MVCResourceCommand {

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {

        long folderId = ParamUtil.getLong(resourceRequest, "folderId");

        try {
            DLFolder dlFolder = DLFolderLocalServiceUtil.getDLFolder(folderId);
            String zipFileName = dlFolder.getName() + ".zip";

            resourceResponse.setContentType("application/zip");
            resourceResponse.setProperty("Content-Disposition", "attachment; filename=\"" + zipFileName + "\"");

            OutputStream out = resourceResponse.getPortletOutputStream();
            ZipOutputStream zipOut = new ZipOutputStream(out);

            addFolderToZip(dlFolder, "", zipOut);

            zipOut.flush();
            zipOut.close();
            out.flush();
            out.close();

        } catch (Exception e) {
            e.printStackTrace();
        }


        return false; 
    }

    
    private void addFolderToZip(DLFolder folder, String parentPath, ZipOutputStream zipOut) throws Exception {
        String folderPath = parentPath + folder.getName() + "/";
        zipOut.putNextEntry(new ZipEntry(folderPath));
        zipOut.closeEntry();

        List<DLFolder> subFolders = DLFolderLocalServiceUtil.getFolders(folder.getRepositoryId(), folder.getFolderId());
        for (DLFolder subFolder : subFolders) {
            addFolderToZip(subFolder, folderPath, zipOut);
        }
        List<FileEntry> fileEntries = DLAppServiceUtil.getFileEntries(folder.getRepositoryId(), folder.getFolderId());
        for (FileEntry fileEntry : fileEntries) {

            try {
                InputStream fileStream = DLFileEntryLocalServiceUtil.getFileAsStream(fileEntry.getFileEntryId(), fileEntry.getVersion());
                if (fileStream == null) {
                    continue;
                }

                zipOut.putNextEntry(new ZipEntry(folderPath + fileEntry.getFileName()));

                byte[] buffer = new byte[4096];
                int bytesRead;
                while ((bytesRead = fileStream.read(buffer)) != -1) {
                    zipOut.write(buffer, 0, bytesRead);
                }

                zipOut.closeEntry(); 
                fileStream.close(); 

            } catch (Exception e) {
            }
        }
    }
}
