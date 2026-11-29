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
// package servlet.request
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HttpServlet"
import "LogUtil"
import "ServletConfig"
import "ServletException"
import "PrintWriter"
import "RequestWorkFlowFactory"
import "ServletRequest"
import "ServletResponse"
import "WorkFlowInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "LicensingException"
import "HttpServletRequest"
import "HttpServletResponse"
import "IOException"

public class RequestHandler : HttpServlet
{
public:
   LogUtil logUtil;

   void jfields_RequestHandler()
   {
    this.logUtil = LogUtil_getInstance();
   }

   RequestHandler jinit_RequestHandler_0()
   {
      jinit_HttpServlet_0();
      jfields_RequestHandler();
      return this;
   }
   virtual void init(ServletConfig config)
   {
        HttpServlet::init(config);
   }
   virtual void destroy()
   {
   }
   virtual void processRequest(HttpServletRequest request, HttpServletResponse response)
   {
      LogConfigTypeFactory jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            PrintWriter out;
            JObject workflowInterface;
            response.setContentType(JR_lit("text/html"));
            out = response.getWriter();
            workflowInterface = RequestWorkFlowFactory_getInstance4(((ServletRequest)(request)), ((ServletResponse)(response)), this.getServletConfig(), this.getServletContext());
            if (workflowInterface != null) {
                out.print(((Integer)((void * (*)(void *))JR_method(workflowInterface, "process"))(workflowInterface)));
            }
            out.flush();
            out.close();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught1;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.SERVLETERROR)) {
                this.logUtil.put(JR_lit("Servlet LicensingException"), this, JR_lit("processRequest()"), e);
            }
            response.sendRedirect(this.abcs.globals.URLGLOBALS.LICENSEERRORPAGE);
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SERVLETERROR)) {
                this.logUtil.put(JR_lit("Servlet Exception"), this, JR_lit("processRequest()"), e);
            }
            response.sendRedirect(this.abcs.globals.URLGLOBALS.ERRORPAGE);
            }
            else jrethrow1 = jcaught1;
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
        return JR_lit("WorkFlow Request Handler");
   }
};


void RequestHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


