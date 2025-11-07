package com.nho.fileTracking.documents.workflow.web.portlet;

import com.liferay.document.library.kernel.service.DLAppServiceUtil;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.util.ParamUtil;
import com.nho.fileTracking.documents.workflow.web.constants.ComNhoFileTrackingDocumentsWorkflowWebPortletKeys;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;

@Component(
		immediate = true,
		property = {
		 "javax.portlet.name=" + ComNhoFileTrackingDocumentsWorkflowWebPortletKeys.COMNHOFILETRACKINGDOCUMENTSWORKFLOWWEB,
	      "mvc.command.name=discard/changes/url"
		},
		service = MVCResourceCommand.class
   )


public class DiscardDraftChanges implements MVCResourceCommand {

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		
		 long fileEntryId = ParamUtil.getLong(resourceRequest, "fileEntryId");
		 try {
				// Cancel checkout – discards draft changes
				DLAppServiceUtil.cancelCheckOut(fileEntryId);

				// Optionally, you can send a JSON response back
				resourceResponse.getWriter().write("{\"status\":\"success\",\"message\":\"Draft changes discarded successfully.\"}");

			} catch (Exception e) {
				e.printStackTrace();
				try {
					resourceResponse.getWriter().write("{\"status\":\"error\",\"message\":\"" + e.getMessage() + "\"}");
				} catch (Exception ex) {
					ex.printStackTrace();
				}
			}
		
		
		return false;
	}

}
