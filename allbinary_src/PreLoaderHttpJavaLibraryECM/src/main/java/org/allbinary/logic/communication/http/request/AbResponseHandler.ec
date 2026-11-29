/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.logic.communication.http.request
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "FREEBLISKET_PATH_GLOBALS"
import "JspTagException"
import "PageContext"
import "ServletException"
import "HttpServletRequest"
import "HttpServletResponse"
import "RequestDispatcher"

public class AbResponseHandler : JObject
{
public:
   LogUtil logUtil;

   void jfields_AbResponseHandler()
   {
    this.logUtil = LogUtil_getInstance();
   }
   AbResponseHandler jinit_AbResponseHandler_0()
   {
      jinit_JObject_0();
      jfields_AbResponseHandler();
      {
      }
      return this;
   }
};


void AbResponseHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void AbResponseHandler_sendJspTagRedirect(PageContext pageContext, Exception e)
{
      LogConfigTypeFactory jtemp1;
      FREEBLISKET_PATH_GLOBALS jtemp2;
      LogConfigTypeFactory jtemp3;
        LogUtil logUtil;
        logUtil = LogUtil_getInstance();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.JSPTAGERROR)) {
                logUtil.put(JR_lit("Jsp Tag Exception"), JR_lit("AbResponseHandler"), JR_lit("sendJspRedirect()"), e);
            }
            jtemp2 = FREEBLISKET_PATH_GLOBALS_getInstance();
            AbResponseHandler_sendRedirect(pageContext, jtemp2.ERRORPAGE);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e2 = (Exception)jcaught1;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.LICENSINGERROR)) {
                logUtil.put(JR_lit("Exception in Redirect Handling"), JR_lit("AbResponseHandler"), JR_lit("sendJspRedirect"), e);
            }
            JR_throw((JspTagException { }).jinit_JspTagException_0());
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
}

void AbResponseHandler_sendServletRedirect(PageContext pageContext, Exception e)
{
      LogConfigTypeFactory jtemp4;
      FREEBLISKET_PATH_GLOBALS jtemp5;
      LogConfigTypeFactory jtemp6;
        LogUtil logUtil;
        logUtil = LogUtil_getInstance();
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.JSPTAGERROR)) {
                logUtil.put(JR_lit("Jsp Tag Exception"), JR_lit("AbResponseHandler"), JR_lit("sendJspRedirect()"), e);
            }
            jtemp5 = FREEBLISKET_PATH_GLOBALS_getInstance();
            AbResponseHandler_sendRedirect(pageContext, jtemp5.ERRORPAGE);
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e2 = (Exception)jcaught2;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.LICENSINGERROR)) {
                logUtil.put(JR_lit("Exception in Redirect Handling"), JR_lit("AbResponseHandler"), JR_lit("sendJspRedirect"), e);
            }
            JR_throw((ServletException { }).jinit_ServletException_0());
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
}

void AbResponseHandler_sendJspTagLicensingRedirect(PageContext pageContext, Exception e)
{
      LogConfigTypeFactory jtemp7;
      FREEBLISKET_PATH_GLOBALS jtemp8;
      LogConfigTypeFactory jtemp9;
        LogUtil logUtil;
        logUtil = LogUtil_getInstance();
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.JSPTAGERROR)) {
                logUtil.put(JR_lit("Licensing Exception"), JR_lit("AbResponseHandler"), JR_lit("sendJspTagLicensingRedirect()"), e);
            }
            jtemp8 = FREEBLISKET_PATH_GLOBALS_getInstance();
            AbResponseHandler_sendRedirect(pageContext, jtemp8.LICENSEERRORPAGE);
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e2 = (Exception)jcaught3;
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.LICENSINGERROR)) {
                logUtil.put(JR_lit("Exception in Redirect Handling"), JR_lit("AbResponseHandler"), JR_lit("sendJspTagLicensingRedirect"), e);
            }
            JR_throw((JspTagException { }).jinit_JspTagException_0());
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
}

void AbResponseHandler_sendServletLicensingRedirect(PageContext pageContext, Exception e)
{
      LogConfigTypeFactory jtemp10;
      FREEBLISKET_PATH_GLOBALS jtemp11;
      LogConfigTypeFactory jtemp12;
        LogUtil logUtil;
        logUtil = LogUtil_getInstance();
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.JSPTAGERROR)) {
                logUtil.put(JR_lit("Licensing Exception"), JR_lit("AbResponseHandler"), JR_lit("sendServletLicensingRedirect()"), e);
            }
            jtemp11 = FREEBLISKET_PATH_GLOBALS_getInstance();
            AbResponseHandler_sendRedirect(pageContext, jtemp11.LICENSEERRORPAGE);
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e2 = (Exception)jcaught4;
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.LICENSINGERROR)) {
                logUtil.put(JR_lit("Exception in Redirect Handling"), JR_lit("AbResponseHandler"), JR_lit("sendServletLicensingRedirect"), e);
            }
            JR_throw((ServletException { }).jinit_ServletException_0());
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
}

void AbResponseHandler_sendRedirect(PageContext pageContext, JString page)
{
        HttpServletRequest request;
        HttpServletResponse response;
        RequestDispatcher requestDispatcher;
        request = ((HttpServletRequest)(pageContext.getRequest()));
        response = ((HttpServletResponse)(pageContext.getResponse()));
        requestDispatcher = request.getRequestDispatcher(page);
        if (response.isCommitted()) {
            response.sendRedirect(page);
        } else {
            {
                JR_Frame jtry5;
                Throwable jrethrow5 = null;
                JR_push(&jtry5);
                if (setjmp(jtry5.buf) == 0) {
                requestDispatcher.forward(request, response);
                JR_pop(&jtry5);
                } else {
                Throwable jcaught5 = jtry5.exception;
                if (JR_isA(jcaught5, class(Exception))) {
                Exception e = (Exception)jcaught5;
                
                pageContext.getOut().print(JR_concat(JR_ofString(JR_lit("Error: ")), JR_ofString(page)));
                }
                else jrethrow5 = jcaught5;
                }
                if (jrethrow5 != null) JR_throw(jrethrow5);
            }
        }
}


