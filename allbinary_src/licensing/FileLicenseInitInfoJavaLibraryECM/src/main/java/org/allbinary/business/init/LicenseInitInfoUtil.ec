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
// package org.allbinary.business.init
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "StringUtil"
import "URLGLOBALS"
import "PATH_GLOBALS"
import "TsUtil"
import "DataOutputStreamFactory"
import "AbDataOutputStream"
import "WeakCrypt"
import "DatabaseEncoder"
import "FileStreamFactory"
import "LicenseInitInfo"
import "AbFileInputStream"
import "AbDataInputStream"
import "StringMaker"
import "CommonLabels"

public class LicenseInitInfoUtil : JObject
{
public:
   LogUtil logUtil;
   StringUtil stringUtil;
   JString INITFILENAME;
   JString ABOUT;
   JString PRIVACY_POLICY;
   JString filePath;

   void jfields_LicenseInitInfoUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.stringUtil = StringUtil_getInstance();
    this.INITFILENAME = JR_lit("licenseinitdata.dat");
    this.ABOUT = JR_lit("about");
    this.PRIVACY_POLICY = JR_lit("privacy_policy");
    this.filePath = this.stringUtil.EMPTY_STRING;
   }

   LicenseInitInfoUtil jinit_LicenseInitInfoUtil_0()
   {
      jinit_JObject_0();
      jfields_LicenseInitInfoUtil();
      return this;
   }
   virtual void setFilePath(JString filePath)
   {
        this.filePath = filePath;
   }
   virtual void write(LicenseInitInfo initData)
   {
      PATH_GLOBALS jtemp1;
      DataOutputStreamFactory jtemp2;
      WeakCrypt jtemp3;
      WeakCrypt jtemp4;
      FileStreamFactory jtemp5;
        if (this.filePath == this.stringUtil.EMPTY_STRING) {
            jtemp1 = PATH_GLOBALS_getInstance();
            this.filePath = JR_concat(JR_ofString(URLGLOBALS_getMainPath()), JR_ofString(jtemp1.INIT_PATH));
        }
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            TsUtil tsUtil;
            AbDataOutputStream dataOutputStream;
            char * licenseIdCrypted;
            int numberOfLicenseServers;
            char * licenseServerCrypted;
            tsUtil = TsUtil_getInstance();
            jtemp2 = DataOutputStreamFactory_getInstance();
            dataOutputStream = jtemp2.getInstance2(this.filePath, this.INITFILENAME);
            jtemp3 = (WeakCrypt { }).jinit_WeakCrypt_1(1);
            licenseIdCrypted = (void *)(tsUtil.getByteArray(jtemp3.encrypt(initData.getLicenseId())));
            dataOutputStream.writeUTF(DatabaseEncoder_encode((void *)(licenseIdCrypted)));
            numberOfLicenseServers = initData.getNumberOfServers();
            dataOutputStream.writeInt(numberOfLicenseServers);
            licenseServerCrypted = null;
            { int index; for (index = 0; index < numberOfLicenseServers; index++) {
                jtemp4 = (WeakCrypt { }).jinit_WeakCrypt_1(3);
                licenseServerCrypted = (void *)(tsUtil.getByteArray(jtemp4.encrypt(initData.getServer(index))));
                dataOutputStream.writeUTF(DatabaseEncoder_encode((void *)(licenseServerCrypted)));
            } }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(JR_concat(JR_ofString(JR_lit("Command Failed: ")), JR_ofString(this.INITFILENAME)), this, JR_lit("write"), e);
            jtemp5 = FileStreamFactory_getInstance();
            jtemp5.delete_(this.filePath, this.INITFILENAME);
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual LicenseInitInfo read()
   {
        return this.readAgain(0);
   }
   virtual LicenseInitInfo readAgain(int initializeCounter)
   {
      PATH_GLOBALS jtemp6;
      WeakCrypt jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      CommonLabels jtemp11;
      WeakCrypt jtemp12;
        JString METHOD_NAME;
        METHOD_NAME = JR_lit("readAgain");
        if (this.filePath == this.stringUtil.EMPTY_STRING) {
            jtemp6 = PATH_GLOBALS_getInstance();
            this.filePath = JR_concat(JR_ofString(URLGLOBALS_getMainPath()), JR_ofString(jtemp6.INIT_PATH));
        }
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            FileStreamFactory fileStreamFactory;
            AbFileInputStream iFile;
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("LicenseInitInfo File: ")), JR_ofString(this.INITFILENAME)), this, METHOD_NAME);
            fileStreamFactory = FileStreamFactory_getInstance();
            iFile = fileStreamFactory.getFileInputStreamInstance(this.filePath, this.INITFILENAME);
            if (iFile != null) {
                AbDataInputStream iData;
                LicenseInitInfo initInfo;
                char * decodedByteArray;
                JString licenseIdDecoded;
                int numberOfLicenseServers;
                JString NEXT_FILE;
                JString licenseServerDecoded;
                iData = (AbDataInputStream { }).jinit_AbDataInputStream_1(iFile);
                initInfo = (LicenseInitInfo { }).jinit_LicenseInitInfo_0();
                decodedByteArray = (void *)(DatabaseEncoder_decode(iData.readUTF()));
                licenseIdDecoded = JString_fromBytes((void *)(decodedByteArray), 0, JR_len((void *)(decodedByteArray)));
                jtemp7 = (WeakCrypt { }).jinit_WeakCrypt_1(1);
                initInfo.setLicenseId(jtemp7.decrypt(licenseIdDecoded));
                numberOfLicenseServers = iData.readInt();
                jtemp11 = CommonLabels_getInstance();
                jtemp10 = (StringMaker { }).jinit_StringMaker_0();
                jtemp9 = jtemp10.append(jtemp11.NEXT);
                jtemp8 = jtemp9.append(JR_lit(" License Server From File: "));
                NEXT_FILE = jtemp8.toString();
                licenseServerDecoded = null;
                { int index; for (index = 0; index < numberOfLicenseServers; index++) {
                    decodedByteArray = (void *)(DatabaseEncoder_decode(iData.readUTF()));
                    licenseServerDecoded = JString_fromBytes((void *)(decodedByteArray), 0, JR_len((void *)(decodedByteArray)));
                    jtemp12 = (WeakCrypt { }).jinit_WeakCrypt_1(3);
                    initInfo.setServer(jtemp12.decrypt(licenseServerDecoded), index);
                    this.logUtil.putF(JR_concat(JR_ofString(NEXT_FILE), JR_ofString(initInfo.getServer(index))), this, METHOD_NAME);
                } }
                { LicenseInitInfo jreturnValue = initInfo; JR_pop(&jtry2); return jreturnValue; }
            } else {
                JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Could Not Load License InitInfo: ")), JR_ofString(this.INITFILENAME))));
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            {
                JR_Frame jtry3;
                Throwable jrethrow3 = null;
                JR_push(&jtry3);
                if (setjmp(jtry3.buf) == 0) {
                this.logUtil.put(JR_concat(JR_ofString(JR_lit("Command Failed: ")), JR_ofString(this.INITFILENAME)), this, METHOD_NAME, e);
                JR_pop(&jtry3);
                } else {
                Throwable jcaught3 = jtry3.exception;
                if (JR_isA(jcaught3, class(Exception))) {
                Exception e2 = (Exception)jcaught3;
                this.logUtil.put(JR_concat(JR_ofString(JR_lit("LicenseInitInfo Read Retry: ")), JR_ofString(this.INITFILENAME)), this, JR_lit("readAgain()"), e2);
                }
                else jrethrow3 = jcaught3;
                }
                if (jrethrow3 != null) JR_throw(jrethrow3);
            }
            JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("LicenseInitInfo Read Error: ")), JR_ofString(this.INITFILENAME))));
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString getFilePath()
   {
        return this.filePath;
   }
};

LicenseInitInfoUtil LicenseInitInfoUtil_instance;

void LicenseInitInfoUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LicenseInitInfoUtil_instance = (LicenseInitInfoUtil { }).jinit_LicenseInitInfoUtil_0();
}

LicenseInitInfoUtil LicenseInitInfoUtil_getInstance()
{
        return (LicenseInitInfoUtil_jclinit(), LicenseInitInfoUtil_instance);
}


