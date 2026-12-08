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
// package org.allbinary.logic.system.security.licensing
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "LicenseInitInfoUtil"
import "PrintLicenseInitInfo"
import "PATH_GLOBALS"
import "File"
import "FileReader"
import "LineNumberReader"
import "StringMaker"
import "LicenseInitInfo"
import "AbeClientInformationInterfaceFactory"
import "AbeClientInformationInterface"
import "XmlRpcAbeLicenseRetrievalClient"
import "AbeLicenseInterface"
import "CommonStrings"

public class LicenseClientAndServerTest : JObject
{
public:
   LogUtil logUtil;
   BasicArrayList vector;

   void jfields_LicenseClientAndServerTest()
   {
    this.logUtil = LogUtil_getInstance();
    this.vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   LicenseClientAndServerTest jinit_LicenseClientAndServerTest_1(JString * options)
   {
      LicenseInitInfoUtil jtemp1;
      PATH_GLOBALS jtemp2;
      jinit_JObject_0();
      jfields_LicenseClientAndServerTest();
      {
        jtemp2 = PATH_GLOBALS_getInstance();
        jtemp1 = LicenseInitInfoUtil_getInstance();
        jtemp1.setFilePath(JR_concat(JR_ofString((PrintLicenseInitInfo_jclinit(), PrintLicenseInitInfo_PATH)), JR_ofString(jtemp2.INIT_PATH)));
        { int index; for (index = 1; index < JR_len(options); index++) {
            this.vector.add(options[index]);
        } }
        if (JR_len(options) < 2) {
            File file;
            FileReader reader;
            LineNumberReader lineNumberReader;
            file = (File { }).jinit_File_1(JR_concat(JR_ofString((PrintLicenseInitInfo_jclinit(), PrintLicenseInitInfo_PATH)), JR_ofString(JR_lit("testlicenseservers.txt"))));
            reader = (FileReader { }).jinit_FileReader_1(file);
            lineNumberReader = (LineNumberReader { }).jinit_LineNumberReader_1(reader);
            while (lineNumberReader.ready()) {
                this.vector.add(lineNumberReader.readLine());
            }
        }
      }
      return this;
   }
   virtual void test()
   {
      LicenseInitInfoUtil jtemp3;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            BasicArrayList list;
            JString TESTING;
            JString PROCESSING;
            JString END;
            JString RESULT;
            int size;
            list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            TESTING = JR_lit("Testing with new licence:<br/>");
            PROCESSING = JR_lit("Processing: <br/>");
            END = JR_lit("<br/>End<br/>");
            RESULT = JR_lit("Test Result: ");
            size = this.vector.size();
            { int index; for (index = 0; index < size; index++) {
                JString serverName;
                stringBuffer.append(TESTING);
                serverName = ((JString)(this.vector.get_(index)));
                {
                    JR_Frame jtry2;
                    Throwable jrethrow2 = null;
                    JR_push(&jtry2);
                    if (setjmp(jtry2.buf) == 0) {
                    LicenseInitInfo licenseInitInfo;
                    JObject abeClientInformation;
                    XmlRpcAbeLicenseRetrievalClient xmlRpcAbeLicenseClient;
                    JObject abeLicenseInterface;
                    licenseInitInfo = (LicenseInitInfo { }).jinit_LicenseInitInfo_0();
                    licenseInitInfo.addServer(serverName);
                    jtemp3 = LicenseInitInfoUtil_getInstance();
                    jtemp3.write(licenseInitInfo);
                    abeClientInformation = AbeClientInformationInterfaceFactory_getInstance();
                    xmlRpcAbeLicenseClient = (XmlRpcAbeLicenseRetrievalClient { }).jinit_XmlRpcAbeLicenseRetrievalClient_1(abeClientInformation);
                    abeLicenseInterface = ((JObject)(xmlRpcAbeLicenseClient.get_(null)));
                    if (abeLicenseInterface != null) {
                        stringBuffer.append(PROCESSING);
                        stringBuffer.append(((JString)((void * (*)(void *))JR_method(abeLicenseInterface, "toString"))(abeLicenseInterface)));
                    }
                    stringBuffer.append(END);
                    this.logUtil.putF(JR_concat(JR_ofString(RESULT), JR_ofString(stringBuffer.toString())), this, JR_lit("test"));
                    stringBuffer.delete_(0, stringBuffer.length());
                    JR_pop(&jtry2);
                    } else {
                    Throwable jcaught2 = jtry2.exception;
                    if (JR_isA(jcaught2, class(Exception))) {
                    Exception e = (Exception)jcaught2;
                    list.add(serverName);
                    this.logUtil.put(JR_concat(JR_ofString(JR_lit("Test Error: ")), JR_ofString(stringBuffer.toString())), this, JR_lit("test"), e);
                    }
                    else jrethrow2 = jcaught2;
                    }
                    if (jrethrow2 != null) JR_throw(jrethrow2);
                }
            } }
            this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Total Servers Failed: ")), JR_ofInt(list.size()))), JR_ofString(JR_lit(" Failed Servers: ")))), JR_ofString(list.toString())), this, JR_lit("test"));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(JR_concat(JR_ofString(JR_lit("Test Error: ")), JR_ofString(stringBuffer.toString())), this, JR_lit("test"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void LicenseClientAndServerTest_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void LicenseClientAndServerTest_main_(JString * args)
{
      CommonStrings jtemp4;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            LicenseClientAndServerTest licensingTest;
            licensingTest = (LicenseClientAndServerTest { }).jinit_LicenseClientAndServerTest_1((void *)(args));
            licensingTest.test();
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            LogUtil logUtil;
            logUtil = LogUtil_getInstance();
            jtemp4 = CommonStrings_getInstance();
            logUtil.put(jtemp4.EXCEPTION, JR_lit("main()"), JR_lit("main()"), e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
}


