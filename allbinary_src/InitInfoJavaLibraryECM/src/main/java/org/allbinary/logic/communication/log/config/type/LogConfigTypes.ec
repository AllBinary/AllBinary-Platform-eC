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
// package org.allbinary.logic.communication.log.config.type
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListD"
import "BasicArrayList"
import "PreLogUtil"
import "LogConfigTypeFactory"
import "LoggingInitInfo"
import "DomSearchHelper"
import "LogConfigTypeData"
import "Node"
import "DomNodeHelper"
import "LogConfigType"

public class LogConfigTypes : JObject
{
public:
   LogConfigTypes jinit_LogConfigTypes_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString LogConfigTypes_JSP_ERROR_NO_FUNCTION;
BasicArrayList LogConfigTypes_LOGGING;

void LogConfigTypes_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LogConfigTypes_JSP_ERROR_NO_FUNCTION = JR_lit("in JSP Not In Function");
   
   LogConfigTypes_LOGGING = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   {
        LogConfigTypes_init();
   }
}

// synchronized
void LogConfigTypes_init()
{
      LogConfigTypeFactory jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            LoggingInitInfo loggingInitInfo;
            BasicArrayList logConfigTypeVector;
            PreLogUtil_put(JR_lit("Initialize LogconfigTypes"), JR_lit("LogConfigTypes"), JR_lit("init()"));
            LogConfigTypeFactory_getInstance();
            loggingInitInfo = (LoggingInitInfo { }).jinit_LoggingInitInfo_0();
            logConfigTypeVector = loggingInitInfo.getTypeList();
            PreLogUtil_put(JR_concat(JR_ofString(JR_lit("Number Of Log Configs: ")), JR_ofInt(loggingInitInfo.getNumberOfLogConfigs())), JR_lit("LogConfigTypes"), JR_lit("init()"));
            PreLogUtil_put(JR_concat(JR_ofString(JR_lit("Number Of Log Config Type Names: ")), JR_ofInt(logConfigTypeVector.size())), JR_lit("LogConfigTypes"), JR_lit("init()"));
            (LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).addAllList(logConfigTypeVector);
            jtemp1 = LogConfigTypeFactory_getInstance();
            (LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).add(jtemp1.NETBEANS_MODULE);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            PreLogUtil_putSE(JR_lit("Unable to initialize LogConfigTypes"), JR_lit("LogConfigTypes"), JR_lit("init()"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
}

LogConfigType LogConfigTypes_getInstance1(Node node)
{
      LogConfigTypeData jtemp2;
      LogConfigTypeData jtemp3;
      JString jtemp4;
        Node nameValueNode;
        JString name;
        Node descriptionValueNode;
        BasicArrayList availableLogConfigTypes;
        int size;
        LogConfigType logConfigType;
        jtemp2 = LogConfigTypeData_getInstance();
        nameValueNode = DomSearchHelper_getNode(jtemp2.NAME, node.getChildNodes());
        name = DomNodeHelper_getTextNodeValue_1(nameValueNode);
        jtemp3 = LogConfigTypeData_getInstance();
        descriptionValueNode = DomSearchHelper_getNodeNoThrow(jtemp3.DESCRIPTION, node.getChildNodes());
        if (descriptionValueNode != null) {
            JString description;
            description = DomNodeHelper_getTextNodeValue_1(descriptionValueNode);
        }
        availableLogConfigTypes = (LogConfigType_jclinit(), LogConfigType_availableLogConfigTypes);
        size = availableLogConfigTypes.size();
        logConfigType = null;
        { int index; for (index = 0; index < size; index++) {
            logConfigType = ((LogConfigType)(availableLogConfigTypes.get_(index)));
            jtemp4 = logConfigType.getName();
            if (jtemp4.compareTo(name) == 0) {
                return logConfigType;
            }
        } }
        JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("No Such LogConfigType: ")), JR_ofString(name))));
}


