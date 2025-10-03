package com.nho.fileTracking.create.user.web.portlet;

import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.model.Role;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.RoleLocalServiceUtil;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.WebKeys;
import com.nho.fileTracking.create.user.web.constants.ComNhoFileTrackingCreateUserWebPortletKeys;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;

@Component(immediate = true, property = {
		"javax.portlet.name=" + ComNhoFileTrackingCreateUserWebPortletKeys.COMNHOFILETRACKINGCREATEUSERWEB,
		"mvc.command.name=/fetching/liferay/role", }, service = MVCResourceCommand.class)
public class FetchingRoleResourceCommand implements MVCResourceCommand {

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		
		    JSONArray responseArray = JSONFactoryUtil.createJSONArray();

	        ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);

	        String[] myRoles = { "Chief Hydrographer", "Joint Chief Hydrographer", "Department Head", "File Initiator", "Officers" };
	        List<Role> roles = new ArrayList<>();

	        for (String roleName : myRoles) {
	            try {
	                Role role = RoleLocalServiceUtil.getRole(themeDisplay.getCompanyId(), roleName);
	                roles.add(role);
	            } catch (Exception e) {
	            }
	        }

	        for (Role role : roles) {
	            JSONObject roleObj = JSONFactoryUtil.createJSONObject();
	            roleObj.put("roleId", role.getRoleId());
	            roleObj.put("roleName", role.getName());
	            responseArray.put(roleObj);
	        }

	        JSONObject jsonFeed = JSONFactoryUtil.createJSONObject();
	        jsonFeed.put("APP_DATA", responseArray);

	        try {
	            resourceResponse.setContentType("application/json");
	            resourceResponse.getWriter().write(jsonFeed.toString());
	        } catch (IOException e) {
	            e.printStackTrace();
	        }

	        return false;
	    }
	}
