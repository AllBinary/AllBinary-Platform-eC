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
// package org.allbinary.bundle.logic.system.loader
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "AbCryptUtil"
import "Globals"
import "URLGLOBALS"
import "AbKeys"
import "ByteArrayInputStream"
import "LicensingException"
import "InputStream"
import "AbeClientInformationInterface"
import "BasicTextJDialog"
import "AbeLicenseInterfaceFactory"
import "AbeLicenseInterface"
import "AbeNoLicense"
import "ExitCloseListener"

public class CryptService : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   AbCryptUtil abCryptUtil;

   void jfields_CryptService()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.abCryptUtil = AbCryptUtil_getInstance();
   }
   CryptService jinit_CryptService_0()
   {
      Globals jtemp1;
      jinit_JObject_0();
      jfields_CryptService();
      {
        
        jtemp1 = Globals_getInstance();
        jtemp1.init(JR_getClass(this).getClassLoader(), JR_lit("./"));
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Set Globals: ")), JR_ofString(URLGLOBALS_getWebappPath())), this, this.commonStrings.CONSTRUCTOR);
      }
      return this;
   }
   virtual InputStream getDecryptedInputStream(JObject abeClientInformation, JString name, InputStream inputStream)
   {
      AbKeys jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString key;
            char * decrypted;
            jtemp3 = AbKeys_getInstance();
            key = jtemp3.getKey(abeClientInformation, name);
            decrypted = this.abCryptUtil.decrypt(inputStream, key);
            { InputStream jreturnValue = (ByteArrayInputStream { }).jinit_ByteArrayInputStream_1((void *)(decrypted)); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught1;
            this.showLicenseDialog(abeClientInformation, e);
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.showLicenseDialog(abeClientInformation, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
        return null;
   }
   void showLicenseDialog(JObject abeClientInformation, Exception e)
   {
      AbeLicenseInterfaceFactory jtemp4;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            BasicTextJDialog basicTextJDialog;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            basicTextJDialog = (BasicTextJDialog { }).jinit_BasicTextJDialog_1(e.getMessage());
            {
                JR_Frame jtry3;
                Throwable jrethrow3 = null;
                JR_push(&jtry3);
                if (setjmp(jtry3.buf) == 0) {
                JObject abeLicenseInterface;
                jtemp4 = AbeLicenseInterfaceFactory_getInstance();
                abeLicenseInterface = jtemp4.getLicenseInstance(abeClientInformation);
                if (abeLicenseInterface != AbeNoLicense_getInstance()) {
                    if (((bool (*)(void *))JR_method(abeLicenseInterface, "isValid"))(abeLicenseInterface)) {
                        basicTextJDialog.setText(JR_lit("Subscription Invalid"));
                    }
                }
                JR_pop(&jtry3);
                } else {
                Throwable jcaught3 = jtry3.exception;
                if (JR_isA(jcaught3, class(LicensingException))) {
                LicensingException e2 = (LicensingException)jcaught3;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e2);
                }
                else jrethrow3 = jcaught3;
                }
                if (jrethrow3 != null) JR_throw(jrethrow3);
            }
            basicTextJDialog.addCloseListener((ExitCloseListener { }).jinit_ExitCloseListener_0());
            basicTextJDialog.setVisible(true);
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e3 = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e3);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void CryptService_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


