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
// package org.allbinary.logic.communication.log.config
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PATH_GLOBALS"
import "BasicArrayList"
import "URLGLOBALS"
import "AbPath"
import "AbFile"
import "DomDocumentHelper"
import "AbFileLocalInputStream"
import "Document"
import "LogConfigsData"
import "NodeList"
import "Node"
import "DomSearchHelper"
import "LogConfigData"
import "BasicArrayListD"
import "LogConfig"
import "XmlDocumentHelper"

public class LoggingInitInfo : JObject
{
public:
   LoggingInitInfo jinit_LoggingInitInfo_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual bool isValid()
   {
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            { bool jreturnValue = true; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            return false;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual int getNumberOfLogConfigs()
   {
        return LoggingInitInfo_logConfigInfoList.size();
   }
   virtual JString toString()
   {
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            Document document;
            document = LoggingInitInfo_getDoc();
            { JString jreturnValue = XmlDocumentHelper_toString1(document); JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            return JR_lit("Error");
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
};

JString LoggingInitInfo_INITFILENAME;
JString LoggingInitInfo_PACKAGE;
BasicArrayList LoggingInitInfo_logConfigInfoList = null;
bool LoggingInitInfo_hasRead = false;

void LoggingInitInfo_jclinit()
{
   static bool jdone = false;
      PATH_GLOBALS jtemp1;
   if (jdone) return;
   jdone = true;
   
   LoggingInitInfo_INITFILENAME = JR_lit("logConfig.xml");
   jtemp1 = PATH_GLOBALS_getInstance();
    
   LoggingInitInfo_PACKAGE = jtemp1.INIT_PATH;
}

// synchronized
Document LoggingInitInfo_getDoc()
{
        JString path;
        AbPath FILEABPATH;
        AbFile file;
        Document document;
        path = JR_concat(JR_ofString(URLGLOBALS_getWebappPath()), JR_ofString((LoggingInitInfo_jclinit(), LoggingInitInfo_PACKAGE)));
        FILEABPATH = (AbPath { }).jinit_AbPath_2(path, (LoggingInitInfo_jclinit(), LoggingInitInfo_INITFILENAME));
        file = AbFile_createAbFileFromAbPath(FILEABPATH);
        document = DomDocumentHelper_create_1_InputStream((AbFileLocalInputStream { }).jinit_AbFileLocalInputStream_1(file));
        return document;
}

// synchronized
void LoggingInitInfo_write()
{
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            LoggingInitInfo_hasRead = false;
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
}

// synchronized
void LoggingInitInfo_read()
{
      LogConfigsData jtemp2;
      LogConfigData jtemp3;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            Document document;
            NodeList logConfigsNodeList;
            Node logConfigsNode;
            BasicArrayList logConfigNodeVector;
            int size;
            document = LoggingInitInfo_getDoc();
            jtemp2 = LogConfigsData_getInstance();
            logConfigsNodeList = document.getElementsByTagName(jtemp2.NAME);
            logConfigsNode = logConfigsNodeList.item(0);
            jtemp3 = LogConfigData_getInstance();
            logConfigNodeVector = DomSearchHelper_getAllNodes(jtemp3.NAME, logConfigsNode.getChildNodes());
            LoggingInitInfo_logConfigInfoList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            size = logConfigNodeVector.size();
            { int i; for (i = 0; i < size; i++) {
                Node node;
                LogConfig logConfigInfo;
                node = ((Node)(logConfigNodeVector.get_(i)));
                logConfigInfo = (LogConfig { }).jinit_LogConfig_1(node);
                LoggingInitInfo_logConfigInfoList.add(logConfigInfo);
            } }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
}

// synchronized
void LoggingInitInfo_setHasRead(bool value)
{
        LoggingInitInfo_hasRead = value;
}

// synchronized
void LoggingInitInfo_updateIfNeeded()
{
        if (!LoggingInitInfo_hasRead) {
            LoggingInitInfo_read();
            LoggingInitInfo_hasRead = true;
            if (LoggingInitInfo_logConfigInfoList == null) {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("Read Failed")));
            }
        }
}

// synchronized
void LoggingInitInfo_set_(BasicArrayList logConfigInfoVector)
{
        LoggingInitInfo_logConfigInfoList = logConfigInfoVector;
}

BasicArrayList LoggingInitInfo_get_()
{
        LoggingInitInfo_updateIfNeeded();
        return LoggingInitInfo_logConfigInfoList;
}

BasicArrayList LoggingInitInfo_getTypeNameList()
{
        BasicArrayList allLogTypeVector;
        int size;
        LoggingInitInfo_updateIfNeeded();
        allLogTypeVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        size = LoggingInitInfo_logConfigInfoList.size();
        { int index; for (index = 0; index < size; index++) {
            LogConfig logConfigInfo;
            BasicArrayList logTypeVector;
            logConfigInfo = ((LogConfig)(LoggingInitInfo_logConfigInfoList.objectArray[index]));
            logTypeVector = logConfigInfo.getTypeVector();
            if (logConfigInfo.isEnabled()) {
                allLogTypeVector.addAllList(logTypeVector);
            }
        } }
        return allLogTypeVector;
}

BasicArrayList LoggingInitInfo_getTypeList()
{
        BasicArrayList allLogTypeVector;
        int size;
        LoggingInitInfo_updateIfNeeded();
        allLogTypeVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        size = LoggingInitInfo_logConfigInfoList.size();
        { int index; for (index = 0; index < size; index++) {
            LogConfig logConfigInfo;
            BasicArrayList logTypeVector;
            logConfigInfo = ((LogConfig)(LoggingInitInfo_logConfigInfoList.objectArray[index]));
            logTypeVector = logConfigInfo.getTypeVector();
            if (logConfigInfo.isEnabled()) {
                allLogTypeVector.addAllList(logTypeVector);
            }
        } }
        return allLogTypeVector;
}


