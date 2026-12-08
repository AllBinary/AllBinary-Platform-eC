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
// package org.allbinary.servlet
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
import "HttpServletResponse"
import "BlisketServletUtil"
import "AbFile"
import "URLGLOBALS"
import "CloudStreamUtil"
import "ByteArrayOutputStream"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "HttpServletRequest"
import "ServletException"
import "IOException"

public class MagicalImageServlet : HttpServlet
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;

   void jfields_MagicalImageServlet()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }

   MagicalImageServlet jinit_MagicalImageServlet_0()
   {
      jinit_HttpServlet_0();
      jfields_MagicalImageServlet();
      return this;
   }
   virtual void processRequest(HttpServletRequest request, HttpServletResponse response)
   {
      StreamUtil jtemp1;
      StreamUtil jtemp2;
      BlisketServletUtil jtemp3;
      CloudStreamUtil jtemp4;
      StreamUtil jtemp5;
      LogConfigTypeFactory jtemp7;
        InputStream inputStream;
        inputStream = null;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString requestURI;
            AbFile file;
            ByteArrayOutputStream outputStream;
            char * byteArray;
            jtemp3 = BlisketServletUtil_getInstance();
            jtemp3.init(request);
            requestURI = request.getRequestURI();
            file = AbFile_createAbFile(JR_concat(JR_ofString(URLGLOBALS_getWebappPath()), JR_ofString(requestURI)));
            jtemp4 = CloudStreamUtil_getInstance();
            inputStream = jtemp4.getFileAnyWhere(file);
            outputStream = (ByteArrayOutputStream { }).jinit_ByteArrayOutputStream_1(8000);
            jtemp5 = StreamUtil_getInstance();
            byteArray = jtemp5.getByteArray(inputStream, outputStream, (void *)(((char *) JR_newArray(sizeof(char), 16384))));
            response.setContentType(JR_lit("image/jpeg;charset=utf-8"));
            
            response.getOutputStream().write((void *)(byteArray));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.VIEWERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("processRequest()"), e);
            }
            }
            else jrethrow1 = jcaught1;
            }
            jtemp1 = StreamUtil_getInstance();
            jtemp1.close(response.getOutputStream());
            jtemp2 = StreamUtil_getInstance();
            if (!jtemp2.close(inputStream)) {
                response.sendError(HttpServletResponse_SC_NOT_FOUND);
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
        return JR_lit("Serves Up Image From Local or Cloud");
   }
};


void MagicalImageServlet_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


