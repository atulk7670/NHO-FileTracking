package com.nho.fileTracking.create.user.web.portlet;

import com.liferay.portal.kernel.dao.orm.QueryUtil;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.model.Organization;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.OrganizationLocalServiceUtil;
import com.nho.fileTracking.create.user.web.constants.ComNhoFileTrackingCreateUserWebPortletKeys;

import java.io.IOException;
import java.util.List;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;

@Component(immediate = true, property = {
		"javax.portlet.name=" + ComNhoFileTrackingCreateUserWebPortletKeys.COMNHOFILETRACKINGCREATEUSERWEB,
		"mvc.command.name=/fetching/departments", }, service = MVCResourceCommand.class)
public class FetchingDepartmentsResourceCommand implements MVCResourceCommand {

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		 JSONArray responseArray = JSONFactoryUtil.createJSONArray();

	        try {
	            List<Organization> allOrgs = OrganizationLocalServiceUtil.getOrganizations(QueryUtil.ALL_POS, QueryUtil.ALL_POS);

	            for (Organization org : allOrgs) {
	                JSONObject orgObj = JSONFactoryUtil.createJSONObject();
	                orgObj.put("organizationId", org.getOrganizationId());
	                orgObj.put("organizationName", org.getName());
	                responseArray.put(orgObj);
	            }

	            JSONObject jsonFeed = JSONFactoryUtil.createJSONObject();
	            jsonFeed.put("APP_DATA", responseArray);

	            resourceResponse.setContentType("application/json");
	            resourceResponse.getWriter().write(jsonFeed.toString());

	        } catch (IOException e) {
	            e.printStackTrace();
	        }

	        return false;
	    }
	}