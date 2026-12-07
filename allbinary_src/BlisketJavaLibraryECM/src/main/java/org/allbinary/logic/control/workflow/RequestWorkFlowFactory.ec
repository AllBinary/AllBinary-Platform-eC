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
// package org.allbinary.logic.control.workflow
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HttpServletRequest"
import "AbPathData"
import "WorkFlowEntityFactory"
import "WorkFlowInterface"
import "ServletRequest"
import "ServletResponse"
import "ServletConfig"
import "ServletContext"
import "LicensingException"
import "WorkFlowData"
import "WeblisketSession"
import "HashMap"
import "PageContext"

public class RequestWorkFlowFactory : JObject
{
public:
   RequestWorkFlowFactory jinit_RequestWorkFlowFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void RequestWorkFlowFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JObject RequestWorkFlowFactory_getInstance4(ServletRequest request, ServletResponse response, ServletConfig servletConfig, ServletContext servletContext)
{
      AbPathData jtemp1;
      WorkFlowEntity jtemp2;
      WorkFlowEntityFactory jtemp3;
        HttpServletRequest httpRequest;
        JString requestCommand;
        int index;
        JString storeName;
        JString requestName;
        httpRequest = ((HttpServletRequest)(request));
        requestCommand = httpRequest.getPathInfo();
        jtemp1 = AbPathData_getInstance();
        index = requestCommand.indexOf_1(jtemp1.SEPARATOR);
        storeName = requestCommand.substring_2(0, index);
        requestName = requestCommand.substring_2(index, requestCommand.length());
        jtemp3 = WorkFlowEntityFactory_getInstance();
        jtemp2 = jtemp3.create2();
        return jtemp2.get__2(requestName, storeName);
}

JObject RequestWorkFlowFactory_getInstance2(HashMap hashMap, PageContext pageContext)
{
      WorkFlowData jtemp5;
      WorkFlowEntity jtemp6;
      WorkFlowEntityFactory jtemp7;
        JString workFlowName;
        WeblisketSession weblisketSession;
        JString storeName;
        jtemp5 = WorkFlowData_getInstance();
        
        workFlowName = ((JString)(pageContext.getRequest().getParameter(jtemp5.NAME)));
        weblisketSession = (WeblisketSession { }).jinit_WeblisketSession_2_HashMapPageContext(hashMap, pageContext);
        storeName = weblisketSession.getStoreName();
        jtemp7 = WorkFlowEntityFactory_getInstance();
        jtemp6 = jtemp7.create2();
        return jtemp6.get__2(workFlowName, storeName);
}


