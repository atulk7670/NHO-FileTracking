package com.nho.fileTracking.documents.workflow.web.portlet;

import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.LiferayWindowState;
import com.liferay.portal.kernel.portlet.PortletURLFactoryUtil;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.PortalUtil;
import com.liferay.portal.kernel.util.WebKeys;
import com.nho.fileTracking.documents.workflow.web.constants.ComNhoFileTrackingDocumentsWorkflowWebPortletKeys;

import java.io.PrintWriter;

import javax.portlet.PortletException;
import javax.portlet.PortletRequest;
import javax.portlet.PortletURL;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;

@Component(
	immediate = true,
	property = {
			"javax.portlet.name=" + ComNhoFileTrackingDocumentsWorkflowWebPortletKeys.COMNHOFILETRACKINGDOCUMENTSWORKFLOWWEB,
		    "mvc.command.name=get/only/office/edit/url"
	},
	service = MVCResourceCommand.class
)
public class EditWithOnlyOfficeShowUrl implements MVCResourceCommand {

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {

		try {
			// Get fileEntryId from AJAX call
			long fileEntryId = ParamUtil.getLong(resourceRequest, "fileEntryId");

			// Get themeDisplay for portal URL and plid
			ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);

			// Create OnlyOffice Editor Portlet URL
			PortletURL onlyOfficeURL = PortletURLFactoryUtil.create(
				PortalUtil.getHttpServletRequest(resourceRequest),
				"com_onlyoffice_liferay_docs_portlet_EditorPortlet", // OnlyOffice editor portlet ID
				themeDisplay.getPlid(),
				PortletRequest.RENDER_PHASE
			);

			onlyOfficeURL.setWindowState(LiferayWindowState.EXCLUSIVE);
			onlyOfficeURL.setParameter("fileEntryId", String.valueOf(fileEntryId));

			// Build JSON response
			JSONObject json = JSONFactoryUtil.createJSONObject();
			json.put("editURL", onlyOfficeURL.toString());

			resourceResponse.setContentType("application/json");
			PrintWriter writer = resourceResponse.getWriter();
			writer.write(json.toString());
			writer.flush();

			return false; // No further processing
		} catch (Exception e) {
			throw new PortletException("Error generating OnlyOffice edit URL", e);
		}
	}
}
