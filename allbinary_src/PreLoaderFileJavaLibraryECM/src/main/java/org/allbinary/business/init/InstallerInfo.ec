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
import "PATH_GLOBALS"
import "StringUtil"
import "AbPath"
import "URLGLOBALS"
import "AbFile"
import "DataOutputStreamFactory"
import "AbDataOutputStream"
import "WeakCrypt"
import "DatabaseEncoder"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "FILEABPATH"
import "AbFileLocalInputStream"
import "AbDataInputStream"

public class InstallerInfo : JObject
{
public:
   LogUtil logUtil;

   void jfields_InstallerInfo()
   {
    this.logUtil = LogUtil_getInstance();
   }
   InstallerInfo jinit_InstallerInfo_0()
   {
      jinit_JObject_0();
      jfields_InstallerInfo();
      {
      }
      return this;
   }
   virtual void write()
   {
      DataOutputStreamFactory jtemp4;
      JString jtemp5;
      WeakCrypt jtemp6;
      JString jtemp7;
      WeakCrypt jtemp8;
      LogConfigTypeFactory jtemp9;
        AbPath FILEABPATH;
        FILEABPATH = (AbPath { }).jinit_AbPath_2(JR_concat(JR_ofString(URLGLOBALS_getMainPath()), JR_ofString((InstallerInfo_jclinit(), InstallerInfo_PACKAGE))), (InstallerInfo_jclinit(), InstallerInfo_INITFILENAME));
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            AbFile newFile;
            AbDataOutputStream dataOutputStream;
            char * cryptedUserName;
            char * cryptedPassword;
            newFile = AbFile_createAbFileFromAbPath(FILEABPATH);
            newFile.createNewFile();
            jtemp4 = DataOutputStreamFactory_getInstance();
            dataOutputStream = jtemp4.getInstanceForAbFile(newFile);
            jtemp6 = (WeakCrypt { }).jinit_WeakCrypt_1(1);
            jtemp5 = jtemp6.encrypt(this.getUserName());
            cryptedUserName = jtemp5.getBytes();
            jtemp8 = (WeakCrypt { }).jinit_WeakCrypt_1(2);
            jtemp7 = jtemp8.encrypt(this.getPassword());
            cryptedPassword = jtemp7.getBytes();
            dataOutputStream.writeUTF(DatabaseEncoder_encode((void *)(cryptedUserName)));
            dataOutputStream.writeUTF(DatabaseEncoder_encode((void *)(cryptedPassword)));
            InstallerInfo_hasRead = false;
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.PRELOADERERROR)) {
                this.logUtil.putF(JR_lit("Failed"), this, JR_lit("write"));
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   void read()
   {
      LogConfigTypeFactory jtemp10;
      WeakCrypt jtemp11;
      WeakCrypt jtemp12;
      LogConfigTypeFactory jtemp13;
        AbPath FILEABPATH;
        FILEABPATH = (AbPath { }).jinit_AbPath_2(JR_concat(JR_ofString(URLGLOBALS_getMainPath()), JR_ofString((InstallerInfo_jclinit(), InstallerInfo_PACKAGE))), (InstallerInfo_jclinit(), InstallerInfo_INITFILENAME));
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            AbFile file;
            file = AbFile_createAbFileFromAbPath(FILEABPATH);
            if (file.isFile()) {
                AbFileLocalInputStream iFile;
                AbDataInputStream iData;
                JString decryptedUserName;
                JString decryptedPassword;
                iFile = (AbFileLocalInputStream { }).jinit_AbFileLocalInputStream_1(file);
                iData = (AbDataInputStream { }).jinit_AbDataInputStream_1(iFile);
                decryptedUserName = JString_fromBytes((void *)(DatabaseEncoder_decode(iData.readUTF())), 0, JR_len((void *)(DatabaseEncoder_decode(iData.readUTF()))));
                decryptedPassword = JString_fromBytes((void *)(DatabaseEncoder_decode(iData.readUTF())), 0, JR_len((void *)(DatabaseEncoder_decode(iData.readUTF()))));
                jtemp11 = (WeakCrypt { }).jinit_WeakCrypt_1(1);
                this.setUserName(jtemp11.decrypt(decryptedUserName));
                jtemp12 = (WeakCrypt { }).jinit_WeakCrypt_1(2);
                this.setPassword(jtemp12.decrypt(decryptedPassword));
            } else {
                jtemp10 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.PRELOADER)) {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Not a File - Failed Loading: ")), JR_ofString(FILEABPATH.toString())), this, JR_lit("read"));
                }
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp13 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.PRELOADERERROR)) {
                this.logUtil.putF(JR_lit("Failed"), this, JR_lit("read"));
            }
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual void setUserName(JString userName)
   {
        InstallerInfo_userName = userName;
   }
   virtual void setPassword(JString password)
   {
        InstallerInfo_password = password;
   }
   void updateIfNeeded()
   {
      LogConfigTypeFactory jtemp14;
        if (!InstallerInfo_hasRead) {
            InstallerInfo_hasRead = true;
            this.read();
            if ((InstallerInfo_jclinit(), InstallerInfo_userName) == null || (InstallerInfo_jclinit(), InstallerInfo_password) == null) {
                jtemp14 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp14.PRELOADER)) {
                    this.logUtil.putF(JR_lit("Failed"), this, JR_lit("updateIfNeeded"));
                }
            }
        }
   }
   virtual JString getUserName()
   {
        this.updateIfNeeded();
        return (InstallerInfo_jclinit(), InstallerInfo_userName);
   }
   virtual JString getPassword()
   {
        this.updateIfNeeded();
        return (InstallerInfo_jclinit(), InstallerInfo_password);
   }
   virtual bool isValid(JString userName, JString password)
   {
        this.updateIfNeeded();
        if ((InstallerInfo_jclinit(), InstallerInfo_userName) != null && (InstallerInfo_jclinit(), InstallerInfo_userName).compareTo(userName) == 0 && (InstallerInfo_jclinit(), InstallerInfo_password) != null && (InstallerInfo_jclinit(), InstallerInfo_password).compareTo(password) == 0) {
            return true;
        }
        return false;
   }
};

InstallerInfo InstallerInfo_instance;
JString InstallerInfo_INITFILENAME;
JString InstallerInfo_PACKAGE;
JString InstallerInfo_userName;
JString InstallerInfo_password;
bool InstallerInfo_hasRead = false;

void InstallerInfo_jclinit()
{
   static bool jdone = false;
      PATH_GLOBALS jtemp1;
      StringUtil jtemp2;
      StringUtil jtemp3;
   if (jdone) return;
   jdone = true;
   
   InstallerInfo_instance = (InstallerInfo { }).jinit_InstallerInfo_0();
   
   InstallerInfo_INITFILENAME = JR_lit("installerdata.dat");
   jtemp1 = PATH_GLOBALS_getInstance();
    
   InstallerInfo_PACKAGE = jtemp1.INIT_PATH;
   jtemp2 = StringUtil_getInstance();
    
   InstallerInfo_userName = jtemp2.EMPTY_STRING;
   jtemp3 = StringUtil_getInstance();
    
   InstallerInfo_password = jtemp3.EMPTY_STRING;
}

// synchronized
void InstallerInfo_setHasRead(bool value)
{
        InstallerInfo_hasRead = value;
}


