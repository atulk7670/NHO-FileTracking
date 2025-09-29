<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%@ taglib uri="http://java.sun.com/portlet_2_0" prefix="portlet" %>

<%@ taglib uri="http://liferay.com/tld/aui" prefix="aui" %><%@
taglib uri="http://liferay.com/tld/portlet" prefix="liferay-portlet" %><%@
taglib uri="http://liferay.com/tld/theme" prefix="liferay-theme" %><%@
taglib uri="http://liferay.com/tld/ui" prefix="liferay-ui" %>

<liferay-theme:defineObjects />

<portlet:defineObjects />

<% 
String friendlyURL = "";
if(themeDisplay.getLayout().getFriendlyURL().contains("/file-initator")){
	friendlyURL = "document-workflow";
}
if(themeDisplay.getLayout().getFriendlyURL().contains("/admin")){
	friendlyURL = "document-admin";
}
%>
