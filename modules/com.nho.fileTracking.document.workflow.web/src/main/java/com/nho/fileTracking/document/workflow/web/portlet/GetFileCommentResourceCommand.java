package com.nho.fileTracking.document.workflow.web.portlet;

import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.util.ParamUtil;
import com.nho.fileTracking.commons.util.api.ComNhoFileTrackingCommonsUtil;
import com.nho.fileTracking.document.workflow.web.constants.ComNhoFileTrackingDocumentWorkflowWebPortletKeys;

import java.io.IOException;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(
        immediate = true,
        property = {
                "javax.portlet.name=" + ComNhoFileTrackingDocumentWorkflowWebPortletKeys.COMNHOFILETRACKINGDOCUMENTWORKFLOWWEB,
                "mvc.command.name=get/file/comment/url"
        },
        service = MVCResourceCommand.class
)
public class GetFileCommentResourceCommand implements MVCResourceCommand {

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		
		   long folderId = ParamUtil.getLong(resourceRequest, "folderId");
		   
		   JSONArray allComments = comNhoFileTrackingCommonsUtil.getApi(resourceRequest, comNhoFileTrackingCommonsUtil.constantsUtil("comment"));
		
		   JSONArray filteredComments = JSONFactoryUtil.createJSONArray();

		   for (int i = 0; i < allComments.length(); i++) {
	            JSONObject commentObj = allComments.getJSONObject(i);
	            long commentFolderId = commentObj.getLong("folderId");

	            if (commentFolderId == folderId) {

	                // Create a new JSON object in your required format
	                JSONObject formattedComment = JSONFactoryUtil.createJSONObject();
	                formattedComment.put("folderId", commentObj.getLong("folderId"));
	                formattedComment.put("commentText", commentObj.getString("commentText"));
	                formattedComment.put("creatorId", commentObj.getLong("creatorId"));
	                formattedComment.put("creatorName", commentObj.getString("creatorName"));
	                formattedComment.put("dateCreate", commentObj.getString("dateCreate"));

	                filteredComments.put(formattedComment);
	            }
	        }

	        JSONObject responseObj = JSONFactoryUtil.createJSONObject();
	        responseObj.put("comment", filteredComments);

	        System.out.println("---- Filtered Comment JSON ---- " + responseObj);

	        try {
	            resourceResponse.getWriter().write(responseObj.toString());
	        } catch (IOException e) {
	            e.printStackTrace();
	        }

	        return false;
	}
	
	@Reference
	ComNhoFileTrackingCommonsUtil comNhoFileTrackingCommonsUtil;

}
