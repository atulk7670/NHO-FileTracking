package com.nho.fileTracking.create.user.web.portlet;

import com.liferay.expando.kernel.model.ExpandoBridge;
import com.liferay.portal.kernel.exception.PortalException;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.liferay.portal.kernel.model.Organization;
import com.liferay.portal.kernel.model.Role;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.model.UserConstants;
import com.liferay.portal.kernel.model.role.RoleConstants;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.OrganizationLocalServiceUtil;
import com.liferay.portal.kernel.service.RoleLocalServiceUtil;
import com.liferay.portal.kernel.service.UserLocalServiceUtil;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.Validator;
import com.liferay.portal.kernel.util.WebKeys;
import com.nho.fileTracking.create.user.web.constants.ComNhoFileTrackingCreateUserWebPortletKeys;

import java.io.IOException;
import java.util.Arrays;
import java.util.Locale;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;

@Component(immediate = true, property = {
        "javax.portlet.name=" + ComNhoFileTrackingCreateUserWebPortletKeys.COMNHOFILETRACKINGCREATEUSERWEB,
        "mvc.command.name=/user/Data/Info"
}, service = MVCResourceCommand.class)
public class CreateUserResourceCommand implements MVCResourceCommand {

    private static final Log _log = LogFactoryUtil.getLog(CreateUserResourceCommand.class);

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse) throws PortletException {

        JSONObject responseObject = JSONFactoryUtil.createJSONObject();
        ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);

        String firstName = ParamUtil.getString(resourceRequest, "firstName");
        String lastName = ParamUtil.getString(resourceRequest, "lastName");
        String email = ParamUtil.getString(resourceRequest, "email");
        String password = ParamUtil.getString(resourceRequest, "password");
        String confirmPassword = ParamUtil.getString(resourceRequest, "confirmPassword");
        long departmentId = ParamUtil.getLong(resourceRequest, "department"); 
        String roleVal = ParamUtil.getString(resourceRequest, "roleVal");
    

        try {
            long companyId = themeDisplay.getCompanyId();
            long creatorUserId = themeDisplay.getUserId();
            long groupId = themeDisplay.getSiteGroupId();
            long[] groupIds = {groupId};
            Locale locale = themeDisplay.getLocale();

            // Convert frontend role NAMES to role IDs
            long[] roleIdsFromFrontend = new long[0];
            if (Validator.isNotNull(roleVal)) {
                String[] roleNames = roleVal.split(",");
                roleIdsFromFrontend = Arrays.stream(roleNames)
                        .map(String::trim)
                        .mapToLong(roleName -> {
                            try {
                                Role role = RoleLocalServiceUtil.getRole(companyId, roleName);
                                return role.getRoleId();
                            } catch (Exception e) {
                                _log.warn("Role not found: " + roleName);
                                return 0L;
                            }
                        })
                        .filter(id -> id > 0)
                        .toArray();
            }

            // Always assign Site Content Reviewer role
            Role siteContentReviewer = RoleLocalServiceUtil.getRole(companyId, RoleConstants.PORTAL_CONTENT_REVIEWER);
            long[] finalRoleIds = new long[roleIdsFromFrontend.length + 1];
            System.arraycopy(roleIdsFromFrontend, 0, finalRoleIds, 0, roleIdsFromFrontend.length);
            finalRoleIds[finalRoleIds.length - 1] = siteContentReviewer.getRoleId();

            // Default birthday to avoid ContactBirthdayException
            int birthdayMonth = 0; // January
            int birthdayDay = 1;   // 1st
            int birthdayYear = 1970;

            // Create user
            User user = UserLocalServiceUtil.addUser(
                    creatorUserId,
                    companyId,
                    false,
                    password,
                    confirmPassword,
                    true,
                    firstName,
                    email,
                    locale,
                    firstName,
                    "",
                    lastName,
                    0,
                    0,
                    true,
                    birthdayMonth,
                    birthdayDay,
                    birthdayYear,
                    "",
                    UserConstants.TYPE_REGULAR,
                    groupIds,
                    null,
                    finalRoleIds,
                    null,
                    false,
                    new com.liferay.portal.kernel.service.ServiceContext()
            );

            // Set custom fields and organization membership
            ExpandoBridge expandoBridge = user.getExpandoBridge();

            if (departmentId > 0) {
                try {
                    Organization org = OrganizationLocalServiceUtil.getOrganization(departmentId);
                    String departmentName = org.getName();

                    // Set Department custom field as org name
                    expandoBridge.setAttribute("department", departmentName);

                    // Add user to the organization
                    UserLocalServiceUtil.addOrganizationUsers(departmentId, new long[]{user.getUserId()});
                } catch (PortalException e) {
                    _log.error("Invalid department ID: " + departmentId, e);
                }
            }


            String userTypeCF = "User Type";
			String userTypeCFValue = "NHO User";

			ExpandoBridge userType = user.getExpandoBridge();
			userType.setAttribute(userTypeCF, userTypeCFValue);
			
            // Update user after setting custom fields
            UserLocalServiceUtil.updateUser(user);

            responseObject.put("response", "0"); // success
        } catch (Exception e) {
            _log.error("Error creating user", e);
            responseObject.put("response", "1"); // failure
        }

        // Send JSON response
        resourceResponse.setContentType("application/json");
        try {
            resourceResponse.getWriter().write(responseObject.toString());
        } catch (IOException e) {
            _log.error("Error writing response", e);
        }

        return false;
    }
}
