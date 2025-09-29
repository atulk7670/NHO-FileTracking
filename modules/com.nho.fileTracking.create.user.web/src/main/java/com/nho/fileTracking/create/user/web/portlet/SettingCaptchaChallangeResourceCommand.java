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
		"mvc.command.name=setting/captacha/challange/url", }, service = MVCResourceCommand.class)
public class SettingCaptchaChallangeResourceCommand implements MVCResourceCommand {

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		JSONObject jsonFeed = JSONFactoryUtil.createJSONObject();
		JSONArray captchaChallange = JSONFactoryUtil.createJSONArray();
		JSONObject filterData = comNhoFileTrackingCommonsUtil.captchaApi();
		String imageObject = filterData.getString("image");
		String[] imageSepration = imageObject.split(",");
		captchaChallange.put(imageSepration[1]);
		String imageToken = filterData.getString("token");
		captchaChallange.put(imageToken);
		try {
			jsonFeed.put("APP_DATA", captchaChallange);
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
