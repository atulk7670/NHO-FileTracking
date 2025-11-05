package com.nho.fileTracking.documents.workflow.web.portlet;

import com.liferay.document.library.kernel.model.DLVersionNumberIncrease;
import com.liferay.document.library.kernel.service.DLAppServiceUtil;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.ServiceContext;
import com.liferay.portal.kernel.service.ServiceContextFactory;
import com.liferay.portal.kernel.util.ParamUtil;
import com.nho.fileTracking.documents.workflow.web.constants.ComNhoFileTrackingDocumentsWorkflowWebPortletKeys;

import java.io.IOException;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;

@Component(
    immediate = true,
    property = {
        "javax.portlet.name=" + ComNhoFileTrackingDocumentsWorkflowWebPortletKeys.COMNHOFILETRACKINGDOCUMENTSWORKFLOWWEB,
        "mvc.command.name=check/in/doc/url"
    },
    service = MVCResourceCommand.class
)
public class CheckInDocumentResourceCommand implements MVCResourceCommand {

    private static final Log _log = LogFactoryUtil.getLog(CheckInDocumentResourceCommand.class);

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {

        long fileEntryId = ParamUtil.getLong(resourceRequest, "fileEntryId");
        String versionType = ParamUtil.getString(resourceRequest, "versionType");
        String versionNotes = ParamUtil.getString(resourceRequest, "versionNotes");

        _log.info("Check-In Requested for FileEntryId: " + fileEntryId);
        _log.info("Version Type: " + versionType + " | Notes: " + versionNotes);

        try {
            ServiceContext serviceContext = ServiceContextFactory.getInstance(resourceRequest);

            DLVersionNumberIncrease versionIncrease = DLVersionNumberIncrease.MINOR;

            if ("major".equalsIgnoreCase(versionType)) {
                versionIncrease = DLVersionNumberIncrease.MAJOR;
            } else if ("keep".equalsIgnoreCase(versionType)) {
                versionIncrease = DLVersionNumberIncrease.NONE;
            }

            DLAppServiceUtil.checkInFileEntry(
                fileEntryId,
                versionIncrease,
                versionNotes,
                serviceContext
            );

            resourceResponse.getWriter().write("success");
            _log.info("Document checked in successfully: " + fileEntryId);

        } catch (Exception e) {
            _log.error("Error while checking in document", e);
            try {
                resourceResponse.getWriter().write("error: " + e.getMessage());
            } catch (IOException ioException) {
                _log.error(ioException);
            }
        }

        return false;
    }
}
