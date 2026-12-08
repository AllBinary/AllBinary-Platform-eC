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
import "HashMap"
import "InputStream"
import "StreamUtil"
import "BlisketServletUtil"
import "MultipartRequestParams"
import "FileUploadData"
import "HttpServletResponse"
import "StdUtil"
import "AuthenticationHelperFactory"
import "AuthenticationHelper"
import "AuthenticationHelperUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "HttpServletRequest"
import "ServletException"
import "IOException"
import "AbFileOutputStream"
import "FileItem"
import "HttpRequestUtil"
import "AbFile"
import "URLGLOBALS"
import "StringMaker"
import "HttpFileUploadUtil"

public class UploadFileServlet : HttpServlet
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   HashMap requestHashMap;
   JString fileName;

   void jfields_UploadFileServlet()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }

   UploadFileServlet jinit_UploadFileServlet_0()
   {
      jinit_HttpServlet_0();
      jfields_UploadFileServlet();
      return this;
   }
   virtual void processRequest(HttpServletRequest request, HttpServletResponse response)
   {
      StreamUtil jtemp1;
      StreamUtil jtemp2;
      BlisketServletUtil jtemp3;
      MultipartRequestParams jtemp4;
      FileUploadData jtemp5;
      StdUtil jtemp6;
      AuthenticationHelperFactory jtemp7;
      AuthenticationHelperUtil jtemp8;
      LogConfigTypeFactory jtemp10;
        bool isError;
        InputStream inputStream;
        isError = false;
        inputStream = null;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString filePath;
            HashMap hashMap;
            AuthenticationHelper authenticationHelper;
            jtemp3 = BlisketServletUtil_getInstance();
            jtemp3.init(request);
            jtemp4 = (MultipartRequestParams { }).jinit_MultipartRequestParams_1_HttpServletRequest(request);
            this.requestHashMap = jtemp4.toHashMap();
            jtemp5 = FileUploadData_getInstance();
            filePath = ((JString)(this.requestHashMap.get_(jtemp5.UPLOAD_TO_FILE_PATH)));
            if (filePath == null) {
                isError = true;
                response.sendError(HttpServletResponse_SC_NOT_FOUND);
                JR_pop(&jtry1); return;
            }
            jtemp6 = StdUtil_getInstance();
            hashMap = jtemp6.createHashMap();
            jtemp7 = (AuthenticationHelperFactory { }).jinit_AuthenticationHelperFactory_0();
            authenticationHelper = ((AuthenticationHelper)(jtemp7.getInstance2(hashMap, request)));
            if (authenticationHelper.isAuthenticated()) {
                jtemp8 = AuthenticationHelperUtil_getInstance();
                if (jtemp8.isAuthorized(authenticationHelper, filePath)) {
                    this.saveFile(filePath);
                    response.setContentType(JR_lit("text/plain"));
                    
                    response.getOutputStream().write(JR_lit("OK!").getBytes());
                } else {
                    isError = true;
                    response.sendError(HttpServletResponse_SC_UNAUTHORIZED, JR_lit("You are not Authorized"));
                }
            } else {
                isError = true;
                response.sendError(HttpServletResponse_SC_UNAUTHORIZED, JR_lit("Please Login"));
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.VIEWERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("processRequest()"), e);
            }
            isError = true;
            response.sendError(HttpServletResponse_SC_NOT_FOUND);
            }
            else jrethrow1 = jcaught1;
            }
            if (!isError) {
                jtemp1 = StreamUtil_getInstance();
                jtemp1.close(response.getOutputStream());
            }
            jtemp2 = StreamUtil_getInstance();
            if (!jtemp2.close(inputStream)) {
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   void saveFile(JString filePath)
   {
      FileUploadData jtemp11;
      HttpRequestUtil jtemp12;
      LogConfigTypeFactory jtemp13;
        AbFileOutputStream fileOutputStream;
        fileOutputStream = null;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            FileItem fileItem;
            jtemp11 = FileUploadData_getInstance();
            fileItem = ((FileItem)(this.requestHashMap.get_(jtemp11.FILE_DATA)));
            if (fileItem != null && fileItem.getSize() > 1) {
                AbFile file;
                char * byteArray;
                jtemp12 = HttpRequestUtil_getInstance();
                this.fileName = jtemp12.generateFileName(fileItem.getName());
                if (filePath.endsWith(JR_lit("/")) || filePath.endsWith(JR_lit("\\"))) {
                    filePath = JR_concat(JR_ofString(filePath), JR_ofString(this.fileName));
                }
                file = AbFile_createAbFile(JR_concat(JR_ofString(URLGLOBALS_getWebappPath()), JR_ofString(filePath)));
                jtemp13 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.HTTPREQUEST)) {
                    StringMaker stringBuffer;
                    stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                    stringBuffer.append(JR_lit("Uploaded File: "));
                    stringBuffer.append(this.fileName);
                    stringBuffer.append(JR_lit(" New File: "));
                    stringBuffer.append(file.getPath());
                    this.logUtil.putF(stringBuffer.toString(), this, JR_lit("saveFile()"));
                }
                HttpFileUploadUtil_log_1_FileItem(fileItem);
                byteArray = fileItem.get_();
                if (file.isFile()) {
                    file.delete_();
                    file.createNewFile();
                }
                fileOutputStream = AbFileOutputStream_createFromAbFile(file);
                fileOutputStream.write((void *)(byteArray));
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            jrethrow2 = jcaught2;
            }
            if (fileOutputStream != null) {
                fileOutputStream.close();
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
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
        return JR_lit("Upload Cloud Files");
   }
};


void UploadFileServlet_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


