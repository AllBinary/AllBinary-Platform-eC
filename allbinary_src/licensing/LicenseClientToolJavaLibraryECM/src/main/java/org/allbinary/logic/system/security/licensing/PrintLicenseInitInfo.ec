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
import "LicenseInitInfoUtil"
import "PATH_GLOBALS"
import "FileFactory"
import "LicenseInitInfo"
import "BasicArrayList"

public class PrintLicenseInitInfo : JObject
{
public:
   PrintLicenseInitInfo jinit_PrintLicenseInitInfo_1(JString * options)
   {
      LicenseInitInfoUtil jtemp1;
      PATH_GLOBALS jtemp2;
      jinit_JObject_0();
      {
        jtemp2 = PATH_GLOBALS_getInstance();
        jtemp1 = LicenseInitInfoUtil_getInstance();
        jtemp1.setFilePath(JR_concat(JR_ofString((PrintLicenseInitInfo_jclinit(), PrintLicenseInitInfo_PATH)), JR_ofString(jtemp2.INIT_PATH)));
      }
      return this;
   }
   virtual LicenseInitInfo getLicenseInitInfo()
   {
      FileFactory jtemp3;
        LicenseInitInfoUtil licenseInitInfoUtil;
        licenseInitInfoUtil = LicenseInitInfoUtil_getInstance();
        jtemp3 = FileFactory_getInstance();
        if (jtemp3.isFile(licenseInitInfoUtil.getFilePath())) {
            return licenseInitInfoUtil.read();
        } else {
            JR_println(JR_ofString(JR_concat(JR_ofString(JR_lit("No Licence File at: ")), JR_ofString(licenseInitInfoUtil.getFilePath()))));
            return (LicenseInitInfo { }).jinit_LicenseInitInfo_0();
        }
   }
   virtual void printInitInfo()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            LicenseInitInfo licenseInitInfo;
            BasicArrayList list;
            int size;
            licenseInitInfo = this.getLicenseInitInfo();
            JR_println(JR_ofString(JR_concat(JR_ofString(JR_lit("License ID: ")), JR_ofString(licenseInitInfo.getLicenseId()))));
            list = licenseInitInfo.getServerList();
            size = list.size();
            { int index; for (index = 0; index < size; index++) {
                JR_println(JR_ofString(JR_concat(JR_ofString(JR_lit("Lic Serv: ")), JR_ofObject(list.get_(index)))));
            } }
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

JString PrintLicenseInitInfo_PATH;

void PrintLicenseInitInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PrintLicenseInitInfo_PATH = JR_lit("G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\");
}

void PrintLicenseInitInfo_main_(JString * args)
{
        PrintLicenseInitInfo initInfo;
        initInfo = (PrintLicenseInitInfo { }).jinit_PrintLicenseInitInfo_1((void *)(args));
        initInfo.printInitInfo();
}


