package com.nho.fileTracking.create.user.web.portlet;

import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.model.Organization;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.OrganizationLocalServiceUtil;
import com.liferay.portal.kernel.service.UserLocalServiceUtil;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.Validator;
import com.liferay.portal.kernel.util.WebKeys;
import com.nho.fileTracking.create.user.web.constants.ComNhoFileTrackingCreateUserWebPortletKeys;

import java.io.IOException;
import java.util.List;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;

@Component(immediate = true, property = {
		"javax.portlet.name=" + ComNhoFileTrackingCreateUserWebPortletKeys.COMNHOFILETRACKINGCREATEUSERWEB,
		"mvc.command.name=/getting/user/list", }, service = MVCResourceCommand.class)
public class UserListResourceCommand implements MVCResourceCommand {
	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		 ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);
		System.out.println("user----------");
		List<User> users = null;
		try {
			users = UserLocalServiceUtil.getUsers(-1, -1);
		} catch (Exception e) {
			e.printStackTrace();
		}
		JSONArray responseArray = JSONFactoryUtil.createJSONArray();
		String departmentVal = "";
		JSONObject userMap = null;
		for (User user : users) {

			String userTypeCF = "User Type";
			try {
				userTypeCF = (String) user.getExpandoBridge().getAttribute(userTypeCF);
			} catch (Exception e) {
				// TODO: handle exception
			}
			if((Validator.isNull(userTypeCF))) {
				continue;
			}
			String customFieldName = "department";
			try {
				departmentVal = (String) user.getExpandoBridge().getAttribute(customFieldName);
			} catch (Exception e) {
				// TODO: handle exception
			}

			long orgId=0;
			try {
				Organization org = OrganizationLocalServiceUtil.getOrganization(themeDisplay.getCompanyId(), departmentVal);
				 orgId = org.getOrganizationId();
			}catch(Exception e){}
			userMap = JSONFactoryUtil.createJSONObject();
			userMap.put("name", user.getFirstName() + " " + user.getLastName());
			userMap.put("department", Validator.isNotNull(departmentVal) ? departmentVal : "");
			userMap.put("departmentId", orgId);
			if (user.getRoles().size() > 0) {
				userMap.put("role", user.getRoles());
			}
			userMap.put("email", user.getEmailAddress());
			userMap.put("userId", user.getUserId());

			responseArray.put(userMap);
		}
		JSONObject jsonFeed = JSONFactoryUtil.createJSONObject();

		try {
			jsonFeed.put("APP_DATA", responseArray);
			resourceResponse.setContentType("application/json");
			resourceResponse.getWriter().write(jsonFeed.toString());
		} catch (IOException e) {
		}
		return false;
	}

}
