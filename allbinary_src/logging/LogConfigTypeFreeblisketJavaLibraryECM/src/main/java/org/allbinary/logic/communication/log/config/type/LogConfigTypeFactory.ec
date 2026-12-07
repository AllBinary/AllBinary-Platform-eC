/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log.config.type
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogConfigType"
import "PreLogUtil"
import "CommonStrings"

public class LogConfigTypeFactory : JObject
{
public:
   JString NO_DESCRIPTION;
   LogConfigType AUTHENTICATION;
   LogConfigType AUTHENTICATIONERROR;
   LogConfigType CATEGORY;
   LogConfigType CATEGORYERROR;
   LogConfigType CRYPT;
   LogConfigType CRYPTERROR;
   LogConfigType EMAILLOGGING;
   LogConfigType EMAILLOGGINGERROR;
   LogConfigType ENTITYFACTORYERROR;
   LogConfigType NETBEANS_MODULE;
   LogConfigType NETBEANS_MODULE_ERROR;
   LogConfigType FACTORYERROR;
   LogConfigType FILE_;
   LogConfigType FILEERROR;
   LogConfigType HTTP;
   LogConfigType HTTPERROR;
   LogConfigType HTTPREQUEST;
   LogConfigType HTTPREQUESTERROR;
   LogConfigType IDLOGGING;
   LogConfigType JSPEXTRAOUTPUT;
   LogConfigType JSPTAGEXTRAOUTPUT;
   LogConfigType JSPTAG;
   LogConfigType JSPTAGERROR;
   LogConfigType LICENSING;
   LogConfigType LICENSINGERROR;
   LogConfigType LOADER;
   LogConfigType LOADERERROR;
   LogConfigType OS;
   LogConfigType OSERROR;
   LogConfigType PAYMENT;
   LogConfigType PAYMENTERROR;
   LogConfigType PRELOADER;
   LogConfigType PRELOADERERROR;
   LogConfigType PRODUCTSEARCHLOGGING;
   LogConfigType PRODUCTSEARCHLOGGINGERROR;
   LogConfigType SERVLET;
   LogConfigType SERVLETERROR;
   LogConfigType SHIPPINGERROR;
   LogConfigType SQLLOGGINGERROR;
   LogConfigType SQLLOGGING;
   LogConfigType SQLTAGS;
   LogConfigType SQLTAGSERROR;
   LogConfigType STYLE;
   LogConfigType STYLEERROR;
   LogConfigType TAGHELPER;
   LogConfigType TAGHELPERERROR;
   LogConfigType TAGHELPERFACTORY;
   LogConfigType TAGHELPERFACTORYERROR;
   LogConfigType TAX;
   LogConfigType TAXERROR;
   LogConfigType VALIDATION;
   LogConfigType VALIDATIONERROR;
   LogConfigType VIEW;
   LogConfigType VIEWERROR;
   LogConfigType VIEWFACTORYERROR;
   LogConfigType WORKFLOW;
   LogConfigType WORKFLOWERROR;
   LogConfigType XMLLOGGING;
   LogConfigType XMLLOGGINGERROR;
   LogConfigType XSLLOGGING;
   LogConfigType XSLLOGGINGERROR;
   LogConfigType REPLACE;
   LogConfigType REPLACE_INFO;
   LogConfigType REPLACEERROR;
   LogConfigType SQLLOGGINGPOOL;
   LogConfigType SQLLOGGINGPOOLERROR;
   LogConfigType STATICPAGEGENERATIONLOGGING;
   LogConfigType STATICPAGEGENERATIONLOGGINGERROR;

   void jfields_LogConfigTypeFactory()
   {
    this.NO_DESCRIPTION = JR_lit("No Description");
    this.AUTHENTICATION = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Authentication"), this.NO_DESCRIPTION);
    this.AUTHENTICATIONERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Authentication Error"), this.NO_DESCRIPTION);
    this.CATEGORY = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Category"), this.NO_DESCRIPTION);
    this.CATEGORYERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Category Error"), this.NO_DESCRIPTION);
    this.CRYPT = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Crypt"), this.NO_DESCRIPTION);
    this.CRYPTERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Crypt Error"), this.NO_DESCRIPTION);
    this.EMAILLOGGING = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Email"), this.NO_DESCRIPTION);
    this.EMAILLOGGINGERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Email Error"), this.NO_DESCRIPTION);
    this.ENTITYFACTORYERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Entity Factory Error"), this.NO_DESCRIPTION);
    this.NETBEANS_MODULE = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("NetBeans Module"), this.NO_DESCRIPTION);
    this.NETBEANS_MODULE_ERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("NetBeans Module Error"), this.NO_DESCRIPTION);
    this.FACTORYERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("General Factory Error"), this.NO_DESCRIPTION);
    this.FILE_ = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("File"), this.NO_DESCRIPTION);
    this.FILEERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("File Error"), this.NO_DESCRIPTION);
    this.HTTP = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("HTTP"), this.NO_DESCRIPTION);
    this.HTTPERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("HTTP Error"), this.NO_DESCRIPTION);
    this.HTTPREQUEST = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Http Request"), this.NO_DESCRIPTION);
    this.HTTPREQUESTERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Http Request Error"), this.NO_DESCRIPTION);
    this.IDLOGGING = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("ID Logging"), this.NO_DESCRIPTION);
    this.JSPEXTRAOUTPUT = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("JSP Extra Output"), this.NO_DESCRIPTION);
    this.JSPTAGEXTRAOUTPUT = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("JSP Tag Extra Output"), this.NO_DESCRIPTION);
    this.JSPTAG = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("JSP Tag"), this.NO_DESCRIPTION);
    this.JSPTAGERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("JSP Tag Error"), this.NO_DESCRIPTION);
    this.LICENSING = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Licensing"), this.NO_DESCRIPTION);
    this.LICENSINGERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Licensing Error"), this.NO_DESCRIPTION);
    this.LOADER = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Loader"), this.NO_DESCRIPTION);
    this.LOADERERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Loader Error"), this.NO_DESCRIPTION);
    this.OS = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("OS"), this.NO_DESCRIPTION);
    this.OSERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("OS Error"), this.NO_DESCRIPTION);
    this.PAYMENT = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Payment"), this.NO_DESCRIPTION);
    this.PAYMENTERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Payment Error"), this.NO_DESCRIPTION);
    this.PRELOADER = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("PreLoader"), this.NO_DESCRIPTION);
    this.PRELOADERERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("PreLoader Error"), this.NO_DESCRIPTION);
    this.PRODUCTSEARCHLOGGING = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Product Search Logging"), this.NO_DESCRIPTION);
    this.PRODUCTSEARCHLOGGINGERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Product Search Logging Error"), this.NO_DESCRIPTION);
    this.SERVLET = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Servlet"), this.NO_DESCRIPTION);
    this.SERVLETERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Servlet Error"), this.NO_DESCRIPTION);
    this.SHIPPINGERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Shipping Error"), this.NO_DESCRIPTION);
    this.SQLLOGGINGERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("SQL Error"), this.NO_DESCRIPTION);
    this.SQLLOGGING = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("SQL Logging"), this.NO_DESCRIPTION);
    this.SQLTAGS = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("SQL Tag Logging"), this.NO_DESCRIPTION);
    this.SQLTAGSERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("SQL Tag Error"), this.NO_DESCRIPTION);
    this.STYLE = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Style"), this.NO_DESCRIPTION);
    this.STYLEERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Style Error"), this.NO_DESCRIPTION);
    this.TAGHELPER = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Tag Helper"), this.NO_DESCRIPTION);
    this.TAGHELPERERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Tag Helper Error"), this.NO_DESCRIPTION);
    this.TAGHELPERFACTORY = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Tag Helper Factory"), this.NO_DESCRIPTION);
    this.TAGHELPERFACTORYERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Tag Helper Factory Error"), this.NO_DESCRIPTION);
    this.TAX = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Tax"), this.NO_DESCRIPTION);
    this.TAXERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Tax Error"), this.NO_DESCRIPTION);
    this.VALIDATION = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Validation"), this.NO_DESCRIPTION);
    this.VALIDATIONERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Validation Error"), this.NO_DESCRIPTION);
    this.VIEW = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("View"), this.NO_DESCRIPTION);
    this.VIEWERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("View Error"), this.NO_DESCRIPTION);
    this.VIEWFACTORYERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("View Factory Error"), this.NO_DESCRIPTION);
    this.WORKFLOW = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Workflow"), this.NO_DESCRIPTION);
    this.WORKFLOWERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Workflow Error"), this.NO_DESCRIPTION);
    this.XMLLOGGING = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("XML Logging"), this.NO_DESCRIPTION);
    this.XMLLOGGINGERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("XML Logging Error"), this.NO_DESCRIPTION);
    this.XSLLOGGING = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("XSL Logging"), this.NO_DESCRIPTION);
    this.XSLLOGGINGERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("XSL Logging Error"), this.NO_DESCRIPTION);
    this.REPLACE = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Replace"), this.NO_DESCRIPTION);
    this.REPLACE_INFO = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Replace Info"), this.NO_DESCRIPTION);
    this.REPLACEERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Replace Error"), this.NO_DESCRIPTION);
    this.SQLLOGGINGPOOL = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("SQL Pool"), this.NO_DESCRIPTION);
    this.SQLLOGGINGPOOLERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("SQL Pool Error"), this.NO_DESCRIPTION);
    this.STATICPAGEGENERATIONLOGGING = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Static Page Generation Logging"), this.NO_DESCRIPTION);
    this.STATICPAGEGENERATIONLOGGINGERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Static Page Generation Logging Error"), this.NO_DESCRIPTION);
   }
   LogConfigTypeFactory jinit_LogConfigTypeFactory_0()
   {
      CommonStrings jtemp1;
      jinit_JObject_0();
      jfields_LogConfigTypeFactory();
      {
        jtemp1 = CommonStrings_getInstance();
        PreLogUtil_put(JR_lit("FreeBlisket"), this, jtemp1.CONSTRUCTOR);
      }
      return this;
   }
};

LogConfigTypeFactory LogConfigTypeFactory_instance;

void LogConfigTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LogConfigTypeFactory_instance = (LogConfigTypeFactory { }).jinit_LogConfigTypeFactory_0();
}

LogConfigTypeFactory LogConfigTypeFactory_getInstance()
{
        return (LogConfigTypeFactory_jclinit(), LogConfigTypeFactory_instance);
}


