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
import "BufferedReader"
import "InputStreamReader"
import "BasicArrayListD"
import "BasicArrayList"
import "LicenseInitInfoUtil"
import "PrintLicenseInitInfo"
import "PATH_GLOBALS"
import "FileFactory"
import "LicenseInitInfo"
import "File"
import "FileReader"
import "LineNumberReader"

public class SetLicenseInitInfo : JObject
{
public:
   BasicArrayList vector;

   void jfields_SetLicenseInitInfo()
   {
    this.vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   SetLicenseInitInfo jinit_SetLicenseInitInfo_1(JString * options)
   {
      LicenseInitInfoUtil jtemp1;
      PATH_GLOBALS jtemp2;
      jinit_JObject_0();
      jfields_SetLicenseInitInfo();
      {
        jtemp2 = PATH_GLOBALS_getInstance();
        jtemp1 = LicenseInitInfoUtil_getInstance();
        jtemp1.setFilePath(JR_concat(JR_ofString((PrintLicenseInitInfo_jclinit(), PrintLicenseInitInfo_PATH)), JR_ofString(jtemp2.INIT_PATH)));
        { int index; for (index = 1; index < JR_len(options); index++) {
            this.vector.add(options[index]);
        } }
      }
      return this;
   }
   virtual LicenseInitInfo getLicenseInitInfo()
   {
      FileFactory jtemp3;
        LicenseInitInfoUtil licenseInitInfoUtil;
        licenseInitInfoUtil = LicenseInitInfoUtil_getInstance();
        jtemp3 = FileFactory_getInstance();
        if (jtemp3.isFile(licenseInitInfoUtil.INITFILENAME)) {
            return licenseInitInfoUtil.read();
        } else {
            return (LicenseInitInfo { }).jinit_LicenseInitInfo_0();
        }
   }
   virtual void createNewLicenseInitInfo(BasicArrayList licenceServerVector)
   {
      LicenseInitInfoUtil jtemp4;
      LicenseInitInfoUtil jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            LicenseInitInfo licenseInitInfo;
            File file;
            FileReader reader;
            LineNumberReader lineNumberReader;
            if (licenceServerVector == null) {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("null BasicArrayList Passed - Just Make Empty if you want")));
            }
            licenseInitInfo = this.getLicenseInitInfo();
            JR_println(JR_ofString(JR_lit("License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php")));
            licenseInitInfo.clearServers();
            file = (File { }).jinit_File_1(JR_concat(JR_ofString((PrintLicenseInitInfo_jclinit(), PrintLicenseInitInfo_PATH)), JR_ofString(JR_lit("licenseservers.txt"))));
            reader = (FileReader { }).jinit_FileReader_1(file);
            lineNumberReader = (LineNumberReader { }).jinit_LineNumberReader_1(reader);
            while (lineNumberReader.ready()) {
                licenseInitInfo.addServer(lineNumberReader.readLine());
            }
            jtemp4 = LicenseInitInfoUtil_getInstance();
            jtemp4.write(licenseInitInfo);
            jtemp5 = LicenseInitInfoUtil_getInstance();
            jtemp5.read();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JR_print(JR_ofString(JR_concat(JR_ofString(JR_lit("Error: ")), JR_ofObject(e))));
            e.printStackTrace();
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

BufferedReader SetLicenseInitInfo_stdinput;

void SetLicenseInitInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SetLicenseInitInfo_stdinput = (BufferedReader { }).jinit_BufferedReader_1((InputStreamReader { }).jinit_InputStreamReader_1(System_in));
}

void SetLicenseInitInfo_main_(JString * args)
{
        SetLicenseInitInfo initInfo;
        initInfo = (SetLicenseInitInfo { }).jinit_SetLicenseInitInfo_1((void *)(args));
        initInfo.createNewLicenseInitInfo((BasicArrayListD { }).jinit_BasicArrayListD_0());
}


