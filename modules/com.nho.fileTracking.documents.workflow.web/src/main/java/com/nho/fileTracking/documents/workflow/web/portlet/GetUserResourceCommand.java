package com.nho.fileTracking.documents.workflow.web.portlet;

import com.liferay.expando.kernel.model.ExpandoBridge;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.UserLocalServiceUtil;
import com.nho.fileTracking.documents.workflow.web.constants.ComNhoFileTrackingDocumentsWorkflowWebPortletKeys;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;

@Component(
        immediate = true,
        property = {
                "javax.portlet.name=" + ComNhoFileTrackingDocumentsWorkflowWebPortletKeys.COMNHOFILETRACKINGDOCUMENTSWORKFLOWWEB,
                "mvc.command.name=get/user/"
        },
        service = MVCResourceCommand.class
)

public class GetUserResourceCommand implements MVCResourceCommand {

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		
		 JSONArray usersArray = JSONFactoryUtil.createJSONArray();

	        List<User> allUsers = UserLocalServiceUtil.getUsers(-1, -1);

	        for (User user : allUsers) {
	            ExpandoBridge expandoBridge = user.getExpandoBridge();
	            String userType = (String) expandoBridge.getAttribute("User Type", false);

	            if ("NHO User".equalsIgnoreCase(userType)) {
	                JSONObject userJSON = JSONFactoryUtil.createJSONObject();
	                userJSON.put("userId", user.getUserId());
	                userJSON.put("fullName", user.getFullName());
	                usersArray.put(userJSON);
	            }
	        }

	        JSONObject response = JSONFactoryUtil.createJSONObject();
	        response.put("users", usersArray);

	        resourceResponse.setContentType("application/json");
	        PrintWriter writer=null;
			try {
				writer = resourceResponse.getWriter();
			} catch (IOException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
	        writer.write(response.toString());
	        writer.close();
	        
	        return false;
	    }
	}