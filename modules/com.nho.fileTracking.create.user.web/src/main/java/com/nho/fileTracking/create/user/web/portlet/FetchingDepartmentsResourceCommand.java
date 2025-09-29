package com.nho.fileTracking.create.user.web.portlet;

import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.nho.fileTracking.commons.util.api.ComNhoFileTrackingCommonsUtil;
import com.nho.fileTracking.create.user.web.constants.ComNhoFileTrackingCreateUserWebPortletKeys;

import java.io.IOException;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = {
		"javax.portlet.name=" + ComNhoFileTrackingCreateUserWebPortletKeys.COMNHOFILETRACKINGCREATEUSERWEB,
		"mvc.command.name=/fetching/departments", }, service = MVCResourceCommand.class)
public class FetchingDepartmentsResourceCommand implements MVCResourceCommand {

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		JSONArray apiResponse = comNhoFileTrackingCommonsUtil.getApi(resourceRequest, comNhoFileTrackingCommonsUtil.constantsUtil("department"));
		JSONObject depObject=JSONFactoryUtil.createJSONObject();
		JSONObject jsonFeed=JSONFactoryUtil.createJSONObject();
		JSONArray responseArray=JSONFactoryUtil.createJSONArray();
		System.out.println("apiResponse:"+apiResponse);
	    for (int i = 0; i < apiResponse.length(); i++) {
	    	depObject=JSONFactoryUtil.createJSONObject();
	        JSONObject project = apiResponse.getJSONObject(i);
	        System.out.println("project:"+project);
	        String department = project.getString("department");
	        depObject.put("department", department);
	        responseArray.put(depObject);
	    }
		try {
			jsonFeed.put("APP_DATA", responseArray);
			resourceResponse.setContentType("application/json");
			resourceResponse.getWriter().write(jsonFeed.toString());
		} catch (IOException e) {
			e.printStackTrace();
		}
		return false;
	}

	@Reference
	ComNhoFileTrackingCommonsUtil comNhoFileTrackingCommonsUtil;

}
