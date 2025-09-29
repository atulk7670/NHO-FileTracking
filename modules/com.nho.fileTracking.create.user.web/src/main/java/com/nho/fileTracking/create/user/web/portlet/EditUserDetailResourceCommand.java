package com.nho.fileTracking.create.user.web.portlet;

import com.liferay.expando.kernel.model.ExpandoBridge;
import com.liferay.portal.kernel.exception.PortalException;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.liferay.portal.kernel.model.Role;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.model.role.RoleConstants;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.RoleLocalServiceUtil;
import com.liferay.portal.kernel.service.UserLocalServiceUtil;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.StringUtil;
import com.liferay.portal.kernel.util.Validator;
import com.liferay.portal.kernel.util.WebKeys;
import com.nho.fileTracking.commons.util.api.ComNhoFileTrackingCommonsUtil;
import com.nho.fileTracking.create.user.web.constants.ComNhoFileTrackingCreateUserWebPortletKeys;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.List;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = {
		"javax.portlet.name=" + ComNhoFileTrackingCreateUserWebPortletKeys.COMNHOFILETRACKINGCREATEUSERWEB,
		"mvc.command.name=/edit/user/details", }, service = MVCResourceCommand.class)
public class EditUserDetailResourceCommand implements MVCResourceCommand {
	private static Log _log = LogFactoryUtil.getLog(EditUserDetailResourceCommand.class.getName());
	@Override
	public synchronized boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		
		ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);
		boolean sendEmailNotification=false;
		boolean sendPasswordNotification=false;
		String userId = ParamUtil.getString(resourceRequest, "userId");
		String newFirstName = ParamUtil.getString(resourceRequest, "editFirstName");
		String newLastName = ParamUtil.getString(resourceRequest, "editLastName");
		String newEmail = ParamUtil.getString(resourceRequest, "editEmail");
		String newConfirmPassword = ParamUtil.getString(resourceRequest, "editConfirmPass");
		String newDepartment = ParamUtil.getString(resourceRequest, "editDepartment");
		String newRole = ParamUtil.getString(resourceRequest, "editRole");
		String originalRole = ParamUtil.getString(resourceRequest, "originalRole");
		String editConsultant = ParamUtil.getString(resourceRequest, "editConsultant");
		User updatePassword = null;
		System.out.println("Hello--------------------------"+newRole);
		if (Validator.isNotNull(newConfirmPassword)) {
			try {
				updatePassword = UserLocalServiceUtil.updatePassword(Long.valueOf(userId), newConfirmPassword,
						newConfirmPassword, false);
			} catch (NumberFormatException | PortalException e) {
				_log.error(e);
			}
		} else {
			try {
				updatePassword = UserLocalServiceUtil.getUser(Long.valueOf(userId));
			} catch (NumberFormatException | PortalException e) {
				_log.info("[User Not Exist]");
			}
		}
		if (Validator.isNotNull(newFirstName)) {
			updatePassword.setFirstName(newFirstName);
		}
		/*
		 * if last name is null it will set to null : in case if admin want to remove
		 * last name
		 */
		updatePassword.setLastName(newLastName);

		if (Validator.isNotNull(newEmail)) {
			updatePassword.setEmailAddress(newEmail);
			sendEmailNotification=true;
		}

		String departmentCF = "Department";
		String departmentCFValue = newDepartment;
		if (Validator.isNotNull(newDepartment)) {
			try {
				ExpandoBridge expandoBridge = updatePassword.getExpandoBridge();
				expandoBridge.setAttribute(departmentCF, departmentCFValue);
			} catch (Exception e) {
				_log.info("Custom Field Error");
			}

		}
		
		String editConsultantType = "Consultant Type";
		String editConsultantTypeValue = editConsultant;
		if (Validator.isNotNull(editConsultantTypeValue)) {
			try {
				ExpandoBridge expandoBridge = updatePassword.getExpandoBridge();
				expandoBridge.setAttribute(editConsultantType, editConsultantTypeValue);
			} catch (Exception e) {
				_log.info("Custom Field Error");
			}
			
		}
		/*
		 * Getting Previous Role For Removing Role
		 * 
		 */
		Role roleOri = null;
		String[] val=originalRole.split(",");
		for(String ori:val) {
			try {
				roleOri = RoleLocalServiceUtil.getRole(updatePassword.getCompanyId(), ori);
			}catch (Exception e) {
			}
			
			if (Validator.isNotNull(roleOri)) {
				try {
					RoleLocalServiceUtil.deleteUserRole(Long.valueOf(userId), roleOri.getRoleId());
				} catch (PortalException e) {
					_log.error(e);
				}
			}
		}
		/*
		 * Getting New Role Id For Setting New Role
		 * 
		 */
		List<Long> roleIdList = new ArrayList<>();
		Role newAssignRole = null;
		String[] newRoles=newRole.split(",");
		for(String editRoles:newRoles) {
			  if("Manager".equals(editRoles)) {
				  try {
					  newAssignRole = RoleLocalServiceUtil.getRole(themeDisplay.getCompanyId(), "Project Manager");
				} catch (PortalException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}
				  
              }else if ("Gaur Employee".equals(editRoles)) {
            	  try {
            		  newAssignRole = RoleLocalServiceUtil.getRole(themeDisplay.getCompanyId(), RoleConstants.SITE_CONTENT_REVIEWER);
				} catch (PortalException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}
            	  
              } else {
            	  try {
            		  newAssignRole = RoleLocalServiceUtil.getRole(themeDisplay.getCompanyId(), editRoles.trim());
				} catch (PortalException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}
              }
			  roleIdList.add(newAssignRole.getRoleId());
			}
		long[] roleIds = null ;
		if(roleIdList.size()>0) {
			 roleIds = roleIdList.stream().mapToLong(Long::longValue).toArray();
		}
		if (Validator.isNotNull(roleIds)) {
			updatePassword.setRoleIds(roleIds);
			try {
				RoleLocalServiceUtil.setUserRoles(Long.valueOf(userId), roleIds);
			} catch (NumberFormatException | PortalException e) {
				_log.error(e);
			}

		}
		JSONObject jsonObject = JSONFactoryUtil.createJSONObject();
		// For Success
		jsonObject.put("status", "1");
		try {
			UserLocalServiceUtil.updateUser(updatePassword);
		} catch (Exception e) {
			sendEmailNotification=false;
			sendPasswordNotification=false;
			_log.error(e);
			/*
			 * throwing exception if email is duplicate
			 * 
			 */
			// For Error
			jsonObject.put("status", "0");
		}
		/*
		 * 
		 *  sending mail if email change 
		 *  
		 *  */
		if(Validator.isNotNull(newEmail)) {
		}
		
		
		ResourceResponse resourceResponse1 = (ResourceResponse) resourceResponse;
		resourceResponse1.setContentType("application/json");
		PrintWriter writer = null;
		try {
			writer = resourceResponse1.getWriter();
		} catch (IOException e) {
		}
		writer.write(jsonObject.toString());
		writer.close();
		return false;
	}

	/*
	 * Method allow to send email when admin change email of user
	 * 
	 */
	public void sendingEmailChangeNotification(ThemeDisplay themeDisplay,String email) {
		
		String templateFromJournalArticle = comNhoFileTrackingCommonsUtil
				.getTemplateFromJournalArticle(themeDisplay.getScopeGroupId(), "");
		if (Validator.isNotNull(templateFromJournalArticle)) {
			templateFromJournalArticle = StringUtil.replace(templateFromJournalArticle,
					new String[] { "[$email$]"},
					new String[] { email});
			comNhoFileTrackingCommonsUtil.sendMailToUsers("Gaurs Admin",
					"admin@gaurs.com",email, templateFromJournalArticle);
			 _log.info("Mail Sent To Address ----------------" + email);
		}
	}
	/*
	 * Method allow to send email when admin change Password of user
	 * 
	 */
	public void sendingPasswordChangeNotification(ThemeDisplay themeDisplay,String password,String email) {
		String templateFromJournalArticle = comNhoFileTrackingCommonsUtil
				.getTemplateFromJournalArticle(themeDisplay.getScopeGroupId(), "");
		if (Validator.isNotNull(templateFromJournalArticle)) {
			templateFromJournalArticle = StringUtil.replace(templateFromJournalArticle,
					new String[] { "[$password$]"},
					new String[] { password});
			comNhoFileTrackingCommonsUtil.sendMailToUsers("Gaurs Admin",
					"admin@gaurs.com",email, templateFromJournalArticle);
			 _log.info("Mail Sent To Address ----------------" + email);
		}

	}

	@Reference
	ComNhoFileTrackingCommonsUtil comNhoFileTrackingCommonsUtil;

}
