package com.nho.fileTracking.documents.workflow.web.portlet;

import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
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
                "mvc.command.name=submit/file/comment/url"
        },
        service = MVCResourceCommand.class
)

public class AddFileCommentResourceCommand implements MVCResourceCommand{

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
	    String comments = ParamUtil.getString(resourceRequest, "newFolderComment");
	    long parentCommentId = ParamUtil.getLong(resourceRequest, "commentId");
	    
	    JSONObject apiRequestJSON = JSONFactoryUtil.createJSONObject();
        apiRequestJSON.put("folderId", folderId);
        apiRequestJSON.put("commentText", comments);
        apiRequestJSON.put("creatorId", userId);
        apiRequestJSON.put("creatorName", fullName);
        apiRequestJSON.put("dateCreate", isoDate);
        
        apiRequestJSON.put("parentCommentId", parentCommentId);
        
        System.out.println("---apiRequestJSON-"+apiRequestJSON);
       
       String result= comNhoFileTrackingCommonsUtil.postApi(apiRequestJSON,resourceRequest,comNhoFileTrackingCommonsUtil.constantsUtil("comment"));
       System.out.println("---result"+result);

       try {
           resourceResponse.setContentType("application/json");
           JSONObject responseJSON = JSONFactoryUtil.createJSONObject();
           
           if (result != null && result.contains("Success")) {
               responseJSON.put("status", "success");
               responseJSON.put("comment", apiRequestJSON);
           } else {
               responseJSON.put("status", "error");
               responseJSON.put("message", "Failed to add comment");
           }

           resourceResponse.getWriter().write(responseJSON.toString());
       } catch (Exception e) {
           e.printStackTrace();
       }

       return true;
	}
	
	@Reference
	ComNhoFileTrackingCommonsUtil comNhoFileTrackingCommonsUtil;

}
