package com.nho.fileTracking.create.user.web.portlet;

import com.liferay.expando.kernel.model.ExpandoBridge;
import com.liferay.portal.kernel.exception.PortalException;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.liferay.portal.kernel.model.Role;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.model.UserConstants;
import com.liferay.portal.kernel.model.role.RoleConstants;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.GroupLocalServiceUtil;
import com.liferay.portal.kernel.service.RoleLocalServiceUtil;
import com.liferay.portal.kernel.service.ServiceContext;
import com.liferay.portal.kernel.service.UserLocalServiceUtil;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.Validator;
import com.liferay.portal.kernel.util.WebKeys;
import com.nho.fileTracking.commons.util.api.ComNhoFileTrackingCommonsUtil;
import com.nho.fileTracking.create.user.web.constants.ComNhoFileTrackingCreateUserWebPortletKeys;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.List;
import java.util.Locale;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = {
		"javax.portlet.name=" + ComNhoFileTrackingCreateUserWebPortletKeys.COMNHOFILETRACKINGCREATEUSERWEB,
		"mvc.command.name=/user/Data/Info", }, service = MVCResourceCommand.class)
public class CreateUserResourceCommand implements MVCResourceCommand {
	private static Log _log = LogFactoryUtil.getLog(CreateUserResourceCommand.class.getName());
	
	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		JSONObject responseObject = JSONFactoryUtil.createJSONObject();
		ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);
		String firstName = ParamUtil.getString(resourceRequest, "firstName");
		String lastName = ParamUtil.getString(resourceRequest, "lastName");
		String email = ParamUtil.getString(resourceRequest, "email");
		String role = ParamUtil.getString(resourceRequest, "role");
		String password = ParamUtil.getString(resourceRequest, "password");
		String confirmPassword = ParamUtil.getString(resourceRequest, "confirmPassword");
		String department = ParamUtil.getString(resourceRequest, "department");
		String consultant = ParamUtil.getString(resourceRequest, "consultant");
		String roleVal = ParamUtil.getString(resourceRequest, "roleVal");
		System.out.println("Called----------------"+roleVal);
		long roleId = 0;
		Role customRole = null;
		String[] split = roleVal.split(",");
	
		/*
		 * These Roles Created Manually in LR And Set in FrontEnd Getting The roles From
		 * Front End Choosed By Admin
		 */
		   List<Long> roleIdList = new ArrayList<>();
	        try {
	        	Role commonRole = null;
	            String[] roles = roleVal.split(",");
	            for (String roleName : roles) {
	                Role role1;
	                if("Manager".equals(roleName)) {
	                	System.out.println("Manager");
	                	 role1 = RoleLocalServiceUtil.getRole(themeDisplay.getCompanyId(), "Project Manager");
	                }else if ("Gaur Employee".equals(roleName)) {
	                	 try {
	                		 commonRole = RoleLocalServiceUtil.getRole(themeDisplay.getCompanyId(), "Gaur Employee");
	                		 roleIdList.add(commonRole.getRoleId());
	     				} catch (Exception e) {
	     				}
	                    role1 = RoleLocalServiceUtil.getRole(themeDisplay.getCompanyId(), RoleConstants.SITE_CONTENT_REVIEWER);
	                } else {
	                    role1 = RoleLocalServiceUtil.getRole(themeDisplay.getCompanyId(), roleName.trim());
	                }
	                roleIdList.add(role1.getRoleId());
	            }
	            //For Granting Permission
	           
	            
	        } catch (PortalException e) {
	            _log.error("Failed to fetch roles", e);
	        }

		long[] roleIds = roleIdList.stream().mapToLong(Long::longValue).toArray();

		boolean autoScreenName = true;
		ServiceContext serviceContext = new ServiceContext();
		String password1 = password;
		String password2 = confirmPassword;
		long creatorUserId = themeDisplay.getUserId();
		long companyId = themeDisplay.getCompanyId();
		boolean autoPassword = false;
		long groupId = themeDisplay.getSiteGroupId();
		long[] k = new long[0];
		long[] groupIds = new long[1];
		groupIds[0] = groupId;
		
		String jobTitle = "";
		int prefixId = 0;
		int suffixId = 0;
		boolean male = true;
		Calendar cal = Calendar.getInstance();
		cal.setTime(new Date());
		int month = cal.get(Calendar.MONTH);
		int day = cal.get(Calendar.DAY_OF_MONTH);
		int year = cal.get(Calendar.YEAR);
		int birthdayMonth = month;
		int birthdayDay = day;
		int birthdayYear = year;
		long[] organizationIds = null;
		long[] userGroupIds = null;
		Locale locale = themeDisplay.getLocale();
		String screenName = firstName;
		boolean sendEmail = false;
		if (Validator.isNotNull(roleIds)) {
			try {
				User user = UserLocalServiceUtil.addUser(creatorUserId, companyId, autoPassword, password1, password2,
						autoScreenName, screenName, email, locale, firstName, "", lastName, prefixId, suffixId, male,
						birthdayMonth, birthdayDay, birthdayYear, jobTitle, UserConstants.TYPE_REGULAR, groupIds,
						organizationIds, roleIds, userGroupIds, sendEmail, serviceContext);
				RoleLocalServiceUtil.deleteUserRole(user.getUserId(), roleId);
				
				if (user != null) {
					
					
					
					  boolean hasGaurAdmin = false;
					    List<Role> userRoles = RoleLocalServiceUtil.getUserRoles(user.getUserId());

					    for (Role r : userRoles) {
					        if ("Gaur Admin".equalsIgnoreCase(r.getName())) {
					            hasGaurAdmin = true;
					            break;
					        }
					    }
					    
					    if (!hasGaurAdmin) {
					        try {
					            Role roleToAssign = RoleLocalServiceUtil.getRole(companyId, "User Portal Viewer");
					            RoleLocalServiceUtil.addUserRole(user.getUserId(), roleToAssign.getRoleId());
					            _log.info("Assigned RoleName to user " + user.getFullName());
					        } catch (PortalException e) {
					            _log.error("Unable to assign RoleName", e);
					        }
					    }
					
					String departmentCF = "Department";
					String departmentCFValue = department;

					ExpandoBridge expandoBridge = user.getExpandoBridge();
					expandoBridge.setAttribute(departmentCF, departmentCFValue);
					
					
					String userTypeCF = "User Type";
					String userTypeCFValue = "Gaurs User";

					ExpandoBridge userType = user.getExpandoBridge();
					userType.setAttribute(userTypeCF, userTypeCFValue);
					
					String consultantType = "Consultant Type";
					ExpandoBridge expandoConsultant = user.getExpandoBridge();
					for (String l : split) {
						if(l.equals("External Consultant")) {
							expandoConsultant.setAttribute(consultantType, "External Consultant");
							break;
						}else {
							expandoConsultant.setAttribute(consultantType, "Internal Consultant");
						}
						
					}

					UserLocalServiceUtil.updateUser(user);
					long userSiteGroupId = 41193L;
					assignSiteMembership(user, themeDisplay,userSiteGroupId);

				}
				responseObject.put("response", "0");
			} catch (PortalException e) {
				e.printStackTrace();
				responseObject.put("response", "1");
			}
		} else {
			responseObject.put("response", "Provide a Role");
		}
//		String templateFromJournalArticle = comNhoFileTrackingCommonsUtil
//				.getTemplateFromJournalArticle(themeDisplay.getScopeGroupId(), "");
//		if (Validator.isNotNull(templateFromJournalArticle)) {
//			templateFromJournalArticle = StringUtil.replace(templateFromJournalArticle,
//					new String[] { "[$password$]"},
//					new String[] { confirmPassword});
//			comNhoFileTrackingCommonsUtil.sendMailToUsers("Gaurs Admin",
//					"gaurs@admin.com",themeDisplay.getUser().getEmailAddress(), templateFromJournalArticle);
//			 _log.info("Mail Sent To Address ----------------" + themeDisplay.getUser().getEmailAddress());
//		}


		/* Sending Response To ForntEnd For Confirmation */
		resourceResponse.setContentType("application/json");
		try {
			resourceResponse.getWriter().write(responseObject.toString());
		} catch (IOException e) {
		}

		return false;
	}

	
	 private void assignSiteMembership(User user, ThemeDisplay themeDisplay, long userSiteGroupId) {
	        try {
	            long companyId = themeDisplay.getCompanyId();
	 
	            // Get site group IDs
	            long adminPortalGroupId = getSiteGroupIdByName(themeDisplay, "Admin Portal");
	 
	            // Add user to Admin Portal site
	            if (adminPortalGroupId > 0) {
	                UserLocalServiceUtil.addGroupUser(adminPortalGroupId, user.getUserId());
	 
	                // Assign "Site Content Reviewer" role in Admin Portal
	                Role contentReviewerRole = RoleLocalServiceUtil.getRole(companyId, RoleConstants.SITE_CONTENT_REVIEWER);
	                com.liferay.portal.kernel.service.UserGroupRoleLocalServiceUtil.addUserGroupRoles(
	                    user.getUserId(),
	                    adminPortalGroupId,
	                    new long[]{contentReviewerRole.getRoleId()}
	                );
	            }
	 
	            // Add user to User Portal site (static group ID passed in)
	            if (userSiteGroupId > 0) {
	                UserLocalServiceUtil.addGroupUser(userSiteGroupId, user.getUserId());
	            }
	 
	        } catch (Exception e) {
	            _log.error("Error assigning site memberships and roles", e);
	        }
	    }



	private long getSiteGroupIdByName(ThemeDisplay themeDisplay, String siteName) {
	    try {
	        return GroupLocalServiceUtil.getGroup(themeDisplay.getCompanyId(), siteName).getGroupId();
	    } catch (PortalException e) {
	        _log.error("Site not found: " + siteName, e);
	        return 0;
	    }
	}


	@Reference
	ComNhoFileTrackingCommonsUtil comNhoFileTrackingCommonsUtil;
}
