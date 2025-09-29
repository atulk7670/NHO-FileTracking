package com.nho.fileTracking.commons.util.api;

import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONObject;

import javax.portlet.ResourceRequest;

/**
 * @author hp
 */
public interface ComNhoFileTrackingCommonsUtil {
	public String postApi(JSONObject jsonObject,ResourceRequest resourceRequest,String Url);
	public JSONArray getApi(ResourceRequest resourceRequest,String Url);
	public JSONObject captchaApi();
	public int verifyCaptcha(JSONObject jsonObject );
	public void sendMailToUsers(String subject,String fromAddress, String addresslist,String body);
	public String getTemplateFromJournalArticle(long groupId, String urlTitle);
	public String constantsUtil(String tpye);
}