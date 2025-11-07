package com.nho.fileTracking.documents.workflow.web.portlet;

import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.UserLocalServiceUtil;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.WebKeys;
import com.nho.fileTracking.commons.util.api.ComNhoFileTrackingCommonsUtil;
import com.nho.fileTracking.documents.workflow.web.constants.ComNhoFileTrackingDocumentsWorkflowWebPortletKeys;

import java.time.format.DateTimeFormatter;
import java.util.Date;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(
        immediate = true,
        property = {
                "javax.portlet.name=" + ComNhoFileTrackingDocumentsWorkflowWebPortletKeys.COMNHOFILETRACKINGDOCUMENTSWORKFLOWWEB,
                "mvc.command.name=add/file/history/url"
        },
        service = MVCResourceCommand.class
)

public class AddFileHistoryUtil implements MVCResourceCommand {
	
	@Override
	  public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		
		ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);
		User currentUser = themeDisplay.getUser();
	    long userId = currentUser.getUserId();
	    String fullName = currentUser.getFullName();
	    Date currentDate = new Date();
	    String isoDate = DateTimeFormatter.ISO_INSTANT.format(currentDate.toInstant());
	    
	    long folderId = ParamUtil.getLong(resourceRequest, "folderId");
	    long assigneeUserId = ParamUtil.getLong(resourceRequest, "performedToUserId");
	    String assigneeUserName="";
	    try {
	        User user = UserLocalServiceUtil.getUser(assigneeUserId);
	        assigneeUserName = user.getFullName(); 
	    } catch (Exception e) {
	    }
	    String comments = "";
	    String reason = ParamUtil.getString(resourceRequest, "reason");
	    String fileName = ParamUtil.getString(resourceRequest, "fileName");
	    String statusAfterAction = ParamUtil.getString(resourceRequest, "statusAfterAction");
	    String actionType = ParamUtil.getString(resourceRequest, "actionType");
	    if(actionType.equals("Created")) {
	        comments = "File created by " + fullName + ". Initial status: " + statusAfterAction + ".";
	    } else if(actionType.equals("Assign")) {
	        comments = "File assigned by " + fullName + " to " + assigneeUserName + ". Status: " + statusAfterAction + ".";
	    } else if(actionType.equals("Approved")) {
	        comments = "File approved by " + fullName + ". Status: " + statusAfterAction + ".";
	    } else if(actionType.equals("Rejected")) {
	        comments = "File rejected by " + fullName + ". Status: " + statusAfterAction + ". Reason: " + reason + ".";
	    } else if(actionType.equals("Comment")) {
	        comments = fullName + " added a comment: " + reason + ".";
	    } else if(actionType.equals("Document Added")) {
	        comments = "Document '" + fileName + "' added to File by " + fullName + ".";
        } else if(actionType.equals("ReUpload Document")) {
	        comments = "Document '" + fileName + "' reUplaoded to File by " + fullName + ".";
        } else if(actionType.equals("Edit")) {
        	 comments = "File Edited By " + fullName +". Status: " + statusAfterAction + ".";
        }else if(actionType.equals("Return for correction")) {
        	 comments = "File return for correction by " + fullName + ". Status: " + statusAfterAction + ". Reason: " + reason + ".";
	    }else if(actionType.equals("Document Deleted")) {
	        comments = "Document '" + fileName + "' deleted by " + fullName + ".";
        } 
	    
		 JSONObject apiRequestJSON = JSONFactoryUtil.createJSONObject();
		    apiRequestJSON.put("folderId", folderId);
		    if(actionType.equals("Created")) {
		    apiRequestJSON.put("createdById", userId);
		    apiRequestJSON.put("createdByName", fullName);
		    }else {
	    	apiRequestJSON.put("createdById", "");
		    apiRequestJSON.put("createdByName", "");
		    }
		    if(actionType.equals("Approved")) {
		    	apiRequestJSON.put("approvedOn", isoDate);
		    	apiRequestJSON.put("approvedBy", fullName);
		    }else {
		    	apiRequestJSON.put("approvedOn", "");
		    	apiRequestJSON.put("approvedBy", "");
		    }
	        apiRequestJSON.put("comments", comments);
	        apiRequestJSON.put("performedByUserId", userId);
	        apiRequestJSON.put("performedByUserName", fullName);
	        apiRequestJSON.put("performedToUserId", assigneeUserId);
	        apiRequestJSON.put("performedToUserName", assigneeUserName);
	        apiRequestJSON.put("dateCreate", isoDate);
	        apiRequestJSON.put("statusAfterAction", statusAfterAction);
	        apiRequestJSON.put("actionType", actionType);
	        
	
		 String result= comNhoFileTrackingCommonsUtil.postApi(apiRequestJSON,resourceRequest,comNhoFileTrackingCommonsUtil.constantsUtil("history"));
		 return false;
}


@Reference
ComNhoFileTrackingCommonsUtil comNhoFileTrackingCommonsUtil;
}
