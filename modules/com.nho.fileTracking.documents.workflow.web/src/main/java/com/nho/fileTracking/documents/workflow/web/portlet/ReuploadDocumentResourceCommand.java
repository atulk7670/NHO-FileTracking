package com.nho.fileTracking.documents.workflow.web.portlet;

import com.liferay.document.library.kernel.model.DLFileEntry;
import com.liferay.document.library.kernel.model.DLFileVersion;
import com.liferay.document.library.kernel.model.DLVersionNumberIncrease;
import com.liferay.document.library.kernel.service.DLAppServiceUtil;
import com.liferay.document.library.kernel.service.DLFileEntryLocalServiceUtil;
import com.liferay.document.library.kernel.service.DLFileVersionLocalServiceUtil;
import com.liferay.petra.string.StringPool;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.repository.model.FileEntry;
import com.liferay.portal.kernel.service.ServiceContext;
import com.liferay.portal.kernel.service.ServiceContextFactory;
import com.liferay.portal.kernel.upload.UploadPortletRequest;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.PortalUtil;
import com.liferay.portal.kernel.workflow.WorkflowConstants;
import com.nho.fileTracking.documents.workflow.web.constants.ComNhoFileTrackingDocumentsWorkflowWebPortletKeys;

import java.io.File;
import java.io.InputStream;
import java.util.List;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;

@Component(
	immediate = true,
	property = {
		"javax.portlet.name=" + ComNhoFileTrackingDocumentsWorkflowWebPortletKeys.COMNHOFILETRACKINGDOCUMENTSWORKFLOWWEB,
		"mvc.command.name=reuplaod/document/url"
	},
	service = MVCResourceCommand.class
)
public class ReuploadDocumentResourceCommand implements MVCResourceCommand {

	private static final Log _log = LogFactoryUtil.getLog(ReuploadDocumentResourceCommand.class);

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {

		JSONObject jsonResponse = JSONFactoryUtil.createJSONObject();

		try {
			UploadPortletRequest uploadRequest = PortalUtil.getUploadPortletRequest(resourceRequest);

			long fileEntryId = ParamUtil.getLong(uploadRequest, "fileEntryId");
			String documentName = ParamUtil.getString(uploadRequest, "documentName");
			String description = ParamUtil.getString(uploadRequest, "description");
			String changeLog = "Re-uploaded new version of the document";

			File uploadedFile = uploadRequest.getFile("file");
			InputStream inputStream = uploadRequest.getFileAsStream("file");
			String sourceFileName = uploadRequest.getFileName("file");
			String mimeType = uploadRequest.getContentType("file");
			long size = uploadedFile.length();

			ServiceContext serviceContext = ServiceContextFactory.getInstance(DLFileEntry.class.getName(), resourceRequest);
			serviceContext.setWorkflowAction(WorkflowConstants.ACTION_PUBLISH); // auto-approve new version

			// ✅ Fetch existing entry
			FileEntry fileEntry = DLAppServiceUtil.getFileEntry(fileEntryId);
			String oldVersion = fileEntry.getVersion();

			_log.info("========== Re-upload Started ==========");
			_log.info("File Entry ID: " + fileEntryId);
			_log.info("Existing Version: " + oldVersion);
			_log.info("Document Name: " + documentName);
			_log.info("Mime Type: " + mimeType);
			_log.info("File Size: " + size + " bytes");

			// ✅ Step 1: Check out
			_log.info("Checking out file...");
			DLAppServiceUtil.checkOutFileEntry(fileEntryId, serviceContext);

			// ✅ Step 2: Update draft version
			_log.info("Updating file to create a new draft version...");
			DLAppServiceUtil.updateFileEntry(
				fileEntryId,
				sourceFileName,
				mimeType,
				documentName,
				description,
				changeLog,
				StringPool.BLANK,
				DLVersionNumberIncrease.MAJOR,
				inputStream,
				size,
				null, null, null,
				serviceContext
			);

			// ✅ Small delay to avoid “PWC” Adaptive Media error
			Thread.sleep(500);

			// ✅ Step 3: Check in file (finalize version)
			_log.info("Checking in file (finalizing version)...");
			DLAppServiceUtil.checkInFileEntry(
				fileEntryId,
				DLVersionNumberIncrease.MAJOR,
				changeLog,
				serviceContext
			);

			// ✅ Step 4: Fetch updated entry (use LocalService to bypass cache)
			DLFileEntry refreshedFileEntry = DLFileEntryLocalServiceUtil.getDLFileEntry(fileEntryId);
			String newVersion = refreshedFileEntry.getVersion();

			// ✅ Step 5: Log all versions
			List<DLFileVersion> fileVersions = DLFileVersionLocalServiceUtil.getFileVersions(
				fileEntryId, WorkflowConstants.STATUS_ANY, -1, -1
			);

			_log.info("---------- All Versions ----------");
			for (DLFileVersion version : fileVersions) {
				_log.info(" → Version: " + version.getVersion() + " | Status: " + version.getStatus());
			}
			_log.info("----------------------------------");

			_log.info("Re-upload successful!");
			_log.info("Old Version: " + oldVersion + " → New Version: " + newVersion);
			_log.info("========================================");
			
			
			long folderId = fileEntry.getFolderId();
			long creatorId = fileEntry.getUserId();

			jsonResponse.put("success", true);
			jsonResponse.put("message", "Document re-uploaded successfully and new version created.");
			jsonResponse.put("fileEntryId", fileEntryId);
			jsonResponse.put("oldVersion", oldVersion);
			jsonResponse.put("newVersion", newVersion);
			jsonResponse.put("folderId", folderId);
			jsonResponse.put("creatorId", creatorId);
		

		} catch (Exception e) {
			_log.error("❌ Error while re-uploading document:", e);
			jsonResponse.put("success", false);
			jsonResponse.put("message", e.getMessage());
		}

		try {
			resourceResponse.getWriter().write(jsonResponse.toString());
		} catch (Exception e) {
			throw new PortletException(e);
		}

		return false;
	}
}
