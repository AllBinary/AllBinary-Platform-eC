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
// package org.allbinary.servlet.file
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HttpServlet"
import "LogUtil"
import "CommonStrings"
import "InputStream"
import "StreamUtil"
import "BlisketServletUtil"
import "HttpServletResponse"
import "StringUtil"
import "AbFile"
import "URLGLOBALS"
import "StdUtil"
import "HashMap"
import "AuthenticationHelperFactory"
import "AuthenticationHelper"
import "AuthenticationHelperUtil"
import "CloudStreamUtil"
import "StringMaker"
import "CommonSeps"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "HttpServletRequest"
import "ServletException"
import "IOException"

public class DownloadFileServlet : HttpServlet
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JString DOWNLOAD;
   int DEFAULT_BUFFER_SIZE;

   void jfields_DownloadFileServlet()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.DOWNLOAD = JR_lit("download");
    this.DEFAULT_BUFFER_SIZE = 16384;
   }

   DownloadFileServlet jinit_DownloadFileServlet_0()
   {
      jinit_HttpServlet_0();
      jfields_DownloadFileServlet();
      return this;
   }
   virtual void processRequest(HttpServletRequest request, HttpServletResponse response)
   {
      StreamUtil jtemp1;
      StreamUtil jtemp2;
      BlisketServletUtil jtemp3;
      StringUtil jtemp4;
      StdUtil jtemp5;
      AuthenticationHelperFactory jtemp6;
      AuthenticationHelperUtil jtemp7;
      CloudStreamUtil jtemp8;
      CommonSeps jtemp10;
      StreamUtil jtemp11;
      LogConfigTypeFactory jtemp12;
        InputStream inputStream;
        inputStream = null;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString requestPath;
            int beginIndex;
            JString filePath;
            AbFile file;
            HashMap hashMap;
            AuthenticationHelper authenticationHelper;
            jtemp3 = BlisketServletUtil_getInstance();
            jtemp3.init(request);
            requestPath = request.getRequestURI();
            if (requestPath == null) {
                response.sendError(HttpServletResponse_SC_NOT_FOUND);
                JR_pop(&jtry1); return;
            }
            beginIndex = requestPath.indexOf_1(this.DOWNLOAD);
            jtemp4 = StringUtil_getInstance();
            filePath = jtemp4.EMPTY_STRING;
            if (beginIndex >= 0) {
                filePath = requestPath.substring_1(beginIndex + this.DOWNLOAD.length());
            } else {
                response.sendError(HttpServletResponse_SC_NOT_FOUND);
            }
            file = AbFile_createAbFile(JR_concat(JR_ofString(URLGLOBALS_getWebappPath()), JR_ofString(filePath)));
            if (!file.exists()) {
                response.sendError(HttpServletResponse_SC_NOT_FOUND);
                JR_pop(&jtry1); return;
            }
            jtemp5 = StdUtil_getInstance();
            hashMap = jtemp5.createHashMap();
            jtemp6 = (AuthenticationHelperFactory { }).jinit_AuthenticationHelperFactory_0();
            authenticationHelper = ((AuthenticationHelper)(jtemp6.getInstance2(hashMap, request)));
            if (authenticationHelper.isAuthenticated()) {
                jtemp7 = AuthenticationHelperUtil_getInstance();
                if (jtemp7.isAuthorized(authenticationHelper, filePath)) {
                    JString contentType;
                    StringMaker stringBuffer;
                    jtemp8 = CloudStreamUtil_getInstance();
                    inputStream = jtemp8.getFile(file);
                    
                    contentType = this.getServletContext().getMimeType(file.getName());
                    if (contentType == null) {
                        contentType = JR_lit("application/octet-stream");
                    }
                    response.reset();
                    response.setBufferSize(this.DEFAULT_BUFFER_SIZE);
                    response.setContentType(contentType);
                    response.setHeader(JR_lit("Content-Length"), JR_ofInt(file.length()));
                    stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                    stringBuffer.append(JR_lit("attachment; filename=\""));
                    stringBuffer.append(file.getName());
                    jtemp10 = CommonSeps_getInstance();
                    stringBuffer.append(jtemp10.QUOTE);
                    response.setHeader(JR_lit("Content-Disposition"), stringBuffer.toString());
                    jtemp11 = StreamUtil_getInstance();
                    jtemp11.get_(inputStream, response.getOutputStream(), (void *)(((char *) JR_newArray(sizeof(char), 16348))));
                } else {
                    response.sendError(HttpServletResponse_SC_UNAUTHORIZED, JR_lit("You are not Authorized"));
                }
            } else {
                response.sendError(HttpServletResponse_SC_UNAUTHORIZED, JR_lit("Please Login"));
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.VIEWERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("processRequest()"), e);
            }
            response.sendError(HttpServletResponse_SC_NOT_FOUND);
            }
            else jrethrow1 = jcaught1;
            }
            jtemp1 = StreamUtil_getInstance();
            jtemp1.close(response.getOutputStream());
            jtemp2 = StreamUtil_getInstance();
            if (!jtemp2.close(inputStream)) {
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void doGet(HttpServletRequest request, HttpServletResponse response)
   {
        this.processRequest(request, response);
   }
   virtual void doPost(HttpServletRequest request, HttpServletResponse response)
   {
        this.processRequest(request, response);
   }
   virtual JString getServletInfo()
   {
        return JR_lit("Serves Up Cloud Files");
   }
};


void DownloadFileServlet_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


