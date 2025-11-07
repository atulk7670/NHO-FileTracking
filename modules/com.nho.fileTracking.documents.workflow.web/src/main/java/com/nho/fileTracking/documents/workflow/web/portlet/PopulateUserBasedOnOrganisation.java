package com.nho.fileTracking.documents.workflow.web.portlet;

import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.UserLocalServiceUtil;
import com.liferay.portal.kernel.util.ParamUtil;
import com.nho.fileTracking.documents.workflow.web.constants.ComNhoFileTrackingDocumentsWorkflowWebPortletKeys;

import java.util.List;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;

@Component(
        immediate = true,
		 property = {
			        "javax.portlet.name=" + ComNhoFileTrackingDocumentsWorkflowWebPortletKeys.COMNHOFILETRACKINGDOCUMENTSWORKFLOWWEB,
			        "mvc.command.name=populate/user/url"
			    },

        service = MVCResourceCommand.class
)

public class PopulateUserBasedOnOrganisation implements MVCResourceCommand {

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		
		  long orgId = ParamUtil.getLong(resourceRequest, "orgId");

	        try {
	            List<User> users = UserLocalServiceUtil.getOrganizationUsers(orgId);

	            JSONArray jsonArray = JSONFactoryUtil.createJSONArray();
	            for (User user : users) {
	                JSONObject jsonObj = JSONFactoryUtil.createJSONObject();
	                jsonObj.put("userId", user.getUserId());
	                jsonObj.put("fullName", user.getFullName());
	                jsonArray.put(jsonObj);
	            }

	            resourceResponse.getWriter().write(jsonArray.toString());
	        } catch (Exception e) {
	            throw new PortletException(e);
	        }
	        return false;
	    }
}