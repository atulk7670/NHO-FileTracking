package com.nho.fileTracking.commons.service;

import com.liferay.journal.model.JournalArticle;
import com.liferay.journal.model.JournalArticleDisplay;
import com.liferay.journal.service.JournalArticleLocalServiceUtil;
import com.liferay.mail.kernel.model.MailMessage;
import com.liferay.mail.kernel.service.MailServiceUtil;
import com.liferay.petra.string.StringPool;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.Validator;
import com.liferay.portal.kernel.util.WebKeys;
import com.mashape.unirest.http.HttpResponse;
import com.mashape.unirest.http.Unirest;
import com.mashape.unirest.http.exceptions.UnirestException;
import com.nho.fileTracking.commons.util.api.ComNhoFileTrackingCommonsUtil;

import javax.mail.internet.InternetAddress;
import javax.portlet.ResourceRequest;

import org.json.JSONException;
import org.osgi.service.component.annotations.Component;

@Component(service = ComNhoFileTrackingCommonsUtil.class)

public class CommonUtilImpl implements ComNhoFileTrackingCommonsUtil {
	public static final String Comments="http://localhost:8080/o/c/filecomments/";
	public static final String History="http://localhost:8080/o/c/filehistories/";
	
	private static Log _log = LogFactoryUtil.getLog(CommonUtilImpl.class.getName());
	public static String tokenValue = "";

	public static void getAccessToken(ResourceRequest resourceRequest) {
		String url = "http://localhost:8080/o/oauth2/token";
		Unirest.setTimeouts(0, 0);
		JSONObject jsonObj = null;
		ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);
		String clientId = (String) themeDisplay.getScopeGroup().getExpandoBridge().getAttribute("Client Id");
		String clientSecret = (String) themeDisplay.getScopeGroup().getExpandoBridge().getAttribute("Client Secret");
		HttpResponse<String> response = null;
		try {
			response = Unirest.post(url).header("Content-Type", "application/x-www-form-urlencoded")
					.field("client_id", clientId).field("client_secret", clientSecret)
					.field("grant_type", "client_credentials").asString();
			try {
				jsonObj = JSONFactoryUtil.createJSONObject(response.getBody());
			} catch (JSONException e) {
				e.printStackTrace();
			} catch (com.liferay.portal.kernel.json.JSONException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			_log.error("TOKEN RESPONSE----------------" + response.getCode());
			if (Validator.isNotNull(jsonObj)) {
				tokenValue = jsonObj.getString("access_token");
			}
		} catch (UnirestException e) {
			_log.error("Error----------------" + e.getStackTrace());
		}
	}
	
	@Override
	public String postApi(JSONObject jsonObject, ResourceRequest resourceRequest, String Url) {
		getAccessToken(resourceRequest);
		HttpResponse<String> response = null;
		try {

			response = Unirest.post(Url).header("Accept", "application/json").header("Content-Type", "application/json")
					.header("Authorization", "Bearer " + tokenValue).body(jsonObject.toString()).asString();

		} catch (UnirestException e) {
		}
		_log.info("RESPONSE----------------" + response.getCode());
		if (response.getCode() == 200) {
			return "Success";
		} else {
			return "error";
		}
	}

	@Override
	public JSONArray getApi(ResourceRequest resourceRequest, String Url) {
	    getAccessToken(resourceRequest);

	    JSONArray allItems = JSONFactoryUtil.createJSONArray();
	    int page = 1;
	    int pageSize = 500; // API max per page
	    boolean hasMore = true;

	    while (hasMore) {
	        HttpResponse<String> response = null;
	        try {
	            String paginatedUrl = Url + "?page=" + page + "&pageSize=" + pageSize;
	            response = Unirest.get(paginatedUrl)
	                    .header("Accept", "application/json")
	                    .header("Content-Type", "application/json")
	                    .header("Authorization", "Bearer " + tokenValue)
	                    .asString();
	        } catch (UnirestException e) {
	            _log.error("API request failed on page " + page, e);
	            break;
	        }

	        _log.info("Response of GET API (page " + page + "): " + response.getCode());

	        if (response.getCode() != 200) {
	            break;
	        }

	        JSONObject responseObj = null;
	        try {
	            responseObj = JSONFactoryUtil.createJSONObject(response.getBody());
	        } catch (Exception e) {
	            _log.error("Error parsing API response (page " + page + ")", e);
	            break;
	        }

	        JSONArray items = responseObj.getJSONArray("items");
	        if (items == null || items.length() == 0) {
	            hasMore = false;
	        } else {
	            for (int i = 0; i < items.length(); i++) {
	                allItems.put(items.getJSONObject(i));
	            }
	            _log.info("Page " + page + " fetched, items count: " + items.length());
	            if (items.length() < pageSize) {
	                hasMore = false; // last page
	            } else {
	                page++; // fetch next page
	            }
	        }
	    }

	    _log.info("Total records fetched from all pages: " + allItems.length());
	    return allItems;
	}


	@Override
	public int verifyCaptcha(JSONObject verificationObj) {
		Unirest.setTimeouts(0, 0);
		HttpResponse<String> response = null;
		try {
			response = Unirest.post("http://localhost:8080/o/captcha/v1.0/captcha/response")
					.header("Accept", "application/json").header("Content-Type", "application/json")
					.basicAuth("test@liferay.com", "Giks@123").body(verificationObj.toString()).asString();
		} catch (Exception e) {
			e.printStackTrace();
		}
		_log.info("Captcha Verification Challange--" + response.getCode());
		return response.getCode();
	}

	@Override
	public JSONObject captchaApi() {
		HttpResponse<String> response = null;
		try {
			Unirest.setTimeouts(0, 0);
			response = Unirest.get("http://localhost:8080/o/captcha/v1.0/captcha/challenge")
					.header("accept", "application/json").asString();
		} catch (UnirestException e) {
		}
		JSONObject jsonObj = null;
		try {
			jsonObj = JSONFactoryUtil.createJSONObject(response.getBody());
		} catch (JSONException e) {
		} catch (com.liferay.portal.kernel.json.JSONException e) {
		}
		_log.info("CAPTCHA API RESPONSE  :" + response.getCode());
		return jsonObj;
	}

	@Override
	public void sendMailToUsers(String subject, String fromAddress, String addresslist, String body) {
		try {
			InternetAddress from = new InternetAddress(fromAddress);
			InternetAddress[] to = InternetAddress.parse(addresslist);
			_log.debug("InternetAddress------" + to);
			MailMessage mailMessage = new MailMessage(from, subject, body, true);
			mailMessage.setTo(to);
			MailServiceUtil.sendEmail(mailMessage);
			_log.info("Mail sent");
		} catch (Exception e) {
			_log.error("Could not send mail ----- " + e);
		}
	}
	@Override
	public String getTemplateFromJournalArticle(long groupId, String urlTitle) {
		JournalArticle journalArticle = null;
		String contentBody = StringPool.BLANK;
		try {
			journalArticle = JournalArticleLocalServiceUtil.getArticleByUrlTitle(groupId, urlTitle);
			JournalArticleDisplay articleDisplay = JournalArticleLocalServiceUtil.getArticleDisplay(groupId,
					journalArticle.getArticleId(), null, "en_US", null);
			if (Validator.isNotNull(articleDisplay)) {
				contentBody = articleDisplay.getContent();
			}
		} catch (Exception e) {
			_log.info("WEB TEMPLATE ERROR----"+e.getCause());
		}

		return contentBody;
	}

	@Override
	public String constantsUtil(String Type) {
	    if (Type != null && Type.contains("comment")) {
            return Comments;
        }else  if (Type != null && Type.contains("history")) {
            return History;
        }else {
			return "Invalid URL type";
		}
	}



}
