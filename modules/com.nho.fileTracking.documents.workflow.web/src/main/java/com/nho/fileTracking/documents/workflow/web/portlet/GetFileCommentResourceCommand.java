package com.nho.fileTracking.documents.workflow.web.portlet;

import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.util.ParamUtil;
import com.nho.fileTracking.commons.util.api.ComNhoFileTrackingCommonsUtil;
import com.nho.fileTracking.documents.workflow.web.constants.ComNhoFileTrackingDocumentsWorkflowWebPortletKeys;

import java.io.IOException;
import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(
    immediate = true,
    property = {
        "javax.portlet.name=" + ComNhoFileTrackingDocumentsWorkflowWebPortletKeys.COMNHOFILETRACKINGDOCUMENTSWORKFLOWWEB,
        "mvc.command.name=get/file/comment/url"
    },
    service = MVCResourceCommand.class
)
public class GetFileCommentResourceCommand implements MVCResourceCommand {

    @Reference
    ComNhoFileTrackingCommonsUtil comNhoFileTrackingCommonsUtil;

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {

        long folderId = ParamUtil.getLong(resourceRequest, "folderId");

        // Fetch all comments via API
        JSONArray allComments = comNhoFileTrackingCommonsUtil.getApi(
                resourceRequest,
                comNhoFileTrackingCommonsUtil.constantsUtil("comment")
        );

        // Step 1: Filter comments for the current folder
        JSONArray folderComments = JSONFactoryUtil.createJSONArray();
        for (int i = 0; i < allComments.length(); i++) {
            JSONObject commentObj = allComments.getJSONObject(i);
            if (commentObj.getLong("folderId") == folderId) {
                folderComments.put(commentObj);
            }
        }

        // Step 2: Prepare parent comment array
        JSONArray parentCommentsArray = JSONFactoryUtil.createJSONArray();

        for (int i = 0; i < folderComments.length(); i++) {
            JSONObject commentObj = folderComments.getJSONObject(i);
            long parentCommentId = commentObj.has("parentCommentId")
                    ? commentObj.getLong("parentCommentId")
                    : 0;

            // Only add top-level comments
            if (parentCommentId == 0) {
                JSONObject parentComment = JSONFactoryUtil.createJSONObject();
                parentComment.put("commentId", commentObj.getLong("commentId"));
                parentComment.put("folderId", commentObj.getLong("folderId"));
                parentComment.put("commentText", commentObj.getString("commentText"));
                parentComment.put("creatorId", commentObj.getLong("creatorId"));
                parentComment.put("creatorName", commentObj.getString("creatorName"));
                parentComment.put("dateCreate", commentObj.getString("dateCreate"));

                // Step 3: Attach recursive replies
                JSONArray repliesArray = getReplies(folderComments, commentObj.getLong("commentId"));
                parentComment.put("replies", repliesArray);

                parentCommentsArray.put(parentComment);
            }
        }

        JSONObject responseObj = JSONFactoryUtil.createJSONObject();
        responseObj.put("comment", parentCommentsArray);

        System.out.println("---- Filtered Nested Comments JSON ---- " + responseObj);

        try {
            resourceResponse.setContentType("application/json");
            resourceResponse.getWriter().write(responseObj.toString());
        } catch (IOException e) {
            e.printStackTrace();
        }

        return false;
    }

    /**
     * Recursive method to get all nested replies
     */
    private JSONArray getReplies(JSONArray allComments, long parentId) {
        JSONArray repliesArray = JSONFactoryUtil.createJSONArray();

        for (int i = 0; i < allComments.length(); i++) {
            JSONObject replyObj = allComments.getJSONObject(i);

            if (replyObj.has("parentCommentId") &&
                replyObj.getLong("parentCommentId") == parentId) {

                JSONObject reply = JSONFactoryUtil.createJSONObject();
                reply.put("commentId", replyObj.getLong("commentId"));
                reply.put("commentText", replyObj.getString("commentText"));
                reply.put("creatorId", replyObj.getLong("creatorId"));
                reply.put("creatorName", replyObj.getString("creatorName"));
                reply.put("dateCreate", replyObj.getString("dateCreate"));

                // Recursive call for nested replies
                JSONArray nestedReplies = getReplies(allComments, replyObj.getLong("commentId"));
                reply.put("replies", nestedReplies);

                repliesArray.put(reply);
            }
        }

        return repliesArray;
    }
}
