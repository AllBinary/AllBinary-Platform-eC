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
// package org.allbinary.business.init.db
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DbConnectionInfo"
import "CommonStrings"
import "Directory"
import "HttpData"
import "FREEBLISKET_PATH_GLOBALS"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "PreLogUtil"
import "AbPath"
import "URLGLOBALS"
import "StringUtil"
import "AbFile"
import "DataOutputStreamFactory"
import "AbDataOutputStream"
import "StreamUtil"
import "WeakCrypt"
import "DatabaseEncoder"
import "FILEABPATH"
import "AbFileInputStream"
import "AbDataInputStream"

public class DbInitInfo : DbConnectionInfo
{
public:
   CommonStrings commonStrings;
   Directory directory;
   HttpData httpData;
   JString GET_URL;
   JString PACKAGE;
   JString initFileName;
   bool hasRead;

   void jfields_DbInitInfo()
   {
      FREEBLISKET_PATH_GLOBALS jtemp1;
    this.commonStrings = CommonStrings_getInstance();
    this.directory = Directory_getInstance();
    this.httpData = HttpData_getInstance();
    this.GET_URL = JR_lit("getUrl");
    jtemp1 = FREEBLISKET_PATH_GLOBALS_getInstance();
    this.PACKAGE = jtemp1.DBINITPATH;
    this.hasRead = false;
   }
   DbInitInfo jinit_DbInitInfo_2(JString initFileName, bool read)
   {
      {
        jinit_DbConnectionInfo_0();
        jfields_DbInitInfo();
        this.initFileName = initFileName;
        if (read) {
            this.updateIfNeeded();
        } else {
            this.setHasRead(true);
        }
      }
      return this;
   }
   virtual JString getUrl()
   {
      LogConfigTypeFactory jtemp2;
        JString url;
        url = DbConnectionInfo::getUrl();
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.PRELOADER)) {
            PreLogUtil_put(JR_concat(JR_ofString(this.httpData.URL_LABEL), JR_ofString(url)), this, this.GET_URL);
        }
        return url;
   }
   virtual void write()
   {
      StringUtil jtemp3;
      DataOutputStreamFactory jtemp4;
      StreamUtil jtemp5;
      JString jtemp6;
      WeakCrypt jtemp7;
      JString jtemp8;
      WeakCrypt jtemp9;
      JString jtemp10;
      WeakCrypt jtemp11;
      JString jtemp12;
      WeakCrypt jtemp13;
      JString jtemp14;
      WeakCrypt jtemp15;
      JString jtemp16;
      WeakCrypt jtemp17;
      JString jtemp18;
      WeakCrypt jtemp19;
      LogConfigTypeFactory jtemp20;
        AbPath PATH;
        AbPath FILEABPATH;
        jtemp3 = StringUtil_getInstance();
        PATH = (AbPath { }).jinit_AbPath_2(JR_concat(JR_ofString(URLGLOBALS_getWebappPath()), JR_ofString(this.PACKAGE)), jtemp3.EMPTY_STRING);
        this.directory.create_1_AbPath(PATH);
        FILEABPATH = (AbPath { }).jinit_AbPath_2(JR_concat(JR_ofString(URLGLOBALS_getWebappPath()), JR_ofString(this.PACKAGE)), this.initFileName);
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            AbFile newFile;
            AbDataOutputStream dataOutputStream;
            newFile = AbFile_createAbFileFromAbPath(FILEABPATH);
            newFile.createNewFile();
            jtemp4 = DataOutputStreamFactory_getInstance();
            dataOutputStream = jtemp4.getInstanceForAbFile(newFile);
            {
                JR_Frame jtry2;
                Throwable jrethrow2 = null;
                JR_push(&jtry2);
                if (setjmp(jtry2.buf) == 0) {
                char * cryptedJdbcDriver;
                char * cryptedName;
                char * cryptedUserName;
                char * cryptedPassword;
                char * cryptedSchema;
                char * cryptedServer;
                char * cryptedPort;
                jtemp7 = (WeakCrypt { }).jinit_WeakCrypt_1(1);
                jtemp6 = jtemp7.encrypt(this.getJdbcDriver());
                cryptedJdbcDriver = jtemp6.getBytes();
                jtemp9 = (WeakCrypt { }).jinit_WeakCrypt_1(2);
                jtemp8 = jtemp9.encrypt(this.getName());
                cryptedName = jtemp8.getBytes();
                jtemp11 = (WeakCrypt { }).jinit_WeakCrypt_1(3);
                jtemp10 = jtemp11.encrypt(this.getUserName());
                cryptedUserName = jtemp10.getBytes();
                jtemp13 = (WeakCrypt { }).jinit_WeakCrypt_1(4);
                jtemp12 = jtemp13.encrypt(this.getPassword());
                cryptedPassword = jtemp12.getBytes();
                jtemp15 = (WeakCrypt { }).jinit_WeakCrypt_1(5);
                jtemp14 = jtemp15.encrypt(this.getSchema());
                cryptedSchema = jtemp14.getBytes();
                jtemp17 = (WeakCrypt { }).jinit_WeakCrypt_1(6);
                jtemp16 = jtemp17.encrypt(this.getServer());
                cryptedServer = jtemp16.getBytes();
                jtemp19 = (WeakCrypt { }).jinit_WeakCrypt_1(7);
                jtemp18 = jtemp19.encrypt(this.getPort());
                cryptedPort = jtemp18.getBytes();
                dataOutputStream.writeUTF(DatabaseEncoder_encode((void *)(cryptedJdbcDriver)));
                dataOutputStream.writeUTF(DatabaseEncoder_encode((void *)(cryptedName)));
                dataOutputStream.writeUTF(DatabaseEncoder_encode((void *)(cryptedUserName)));
                dataOutputStream.writeUTF(DatabaseEncoder_encode((void *)(cryptedPassword)));
                dataOutputStream.writeUTF(DatabaseEncoder_encode((void *)(cryptedSchema)));
                dataOutputStream.writeUTF(DatabaseEncoder_encode((void *)(cryptedServer)));
                dataOutputStream.writeUTF(DatabaseEncoder_encode((void *)(cryptedPort)));
                this.hasRead = false;
                JR_pop(&jtry2);
                } else {
                Throwable jcaught2 = jtry2.exception;
                jrethrow2 = jcaught2;
                }
                jtemp5 = StreamUtil_getInstance();
                jtemp5.close(dataOutputStream);
                if (jrethrow2 != null) JR_throw(jrethrow2);
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp20 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp20.PRELOADERERROR)) {
                PreLogUtil_putOE(JR_concat(JR_ofString(JR_lit("Failed Write: ")), JR_ofString(FILEABPATH.toString())), this, JR_lit("write"), e);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   void load()
   {
      LogConfigTypeFactory jtemp21;
      StreamUtil jtemp22;
      WeakCrypt jtemp23;
      WeakCrypt jtemp24;
      WeakCrypt jtemp25;
      WeakCrypt jtemp26;
      WeakCrypt jtemp27;
      WeakCrypt jtemp28;
      WeakCrypt jtemp29;
      LogConfigTypeFactory jtemp30;
        AbPath FILEABPATH;
        FILEABPATH = (AbPath { }).jinit_AbPath_2(JR_concat(JR_ofString(URLGLOBALS_getWebappPath()), JR_ofString(this.PACKAGE)), this.initFileName);
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            AbFile file;
            file = AbFile_createAbFileFromAbPath(FILEABPATH);
            if (file.isFile()) {
                AbFileInputStream iFile;
                AbDataInputStream iData;
                iFile = AbFileInputStream_createFromAbFile(file);
                iData = (AbDataInputStream { }).jinit_AbDataInputStream_1(iFile);
                {
                    JR_Frame jtry4;
                    Throwable jrethrow4 = null;
                    JR_push(&jtry4);
                    if (setjmp(jtry4.buf) == 0) {
                    JString decryptedJdbcDriver;
                    JString decryptedName;
                    JString decryptedUserName;
                    JString decryptedPassword;
                    JString decryptedSchema;
                    JString decryptedServer;
                    JString decryptedPort;
                    StringUtil stringUtil;
                    decryptedJdbcDriver = JString_fromBytes((void *)(DatabaseEncoder_decode(iData.readUTF())), 0, JR_len((void *)(DatabaseEncoder_decode(iData.readUTF()))));
                    decryptedName = JString_fromBytes((void *)(DatabaseEncoder_decode(iData.readUTF())), 0, JR_len((void *)(DatabaseEncoder_decode(iData.readUTF()))));
                    decryptedUserName = JString_fromBytes((void *)(DatabaseEncoder_decode(iData.readUTF())), 0, JR_len((void *)(DatabaseEncoder_decode(iData.readUTF()))));
                    decryptedPassword = JString_fromBytes((void *)(DatabaseEncoder_decode(iData.readUTF())), 0, JR_len((void *)(DatabaseEncoder_decode(iData.readUTF()))));
                    decryptedSchema = JString_fromBytes((void *)(DatabaseEncoder_decode(iData.readUTF())), 0, JR_len((void *)(DatabaseEncoder_decode(iData.readUTF()))));
                    decryptedServer = JString_fromBytes((void *)(DatabaseEncoder_decode(iData.readUTF())), 0, JR_len((void *)(DatabaseEncoder_decode(iData.readUTF()))));
                    decryptedPort = JString_fromBytes((void *)(DatabaseEncoder_decode(iData.readUTF())), 0, JR_len((void *)(DatabaseEncoder_decode(iData.readUTF()))));
                    jtemp23 = (WeakCrypt { }).jinit_WeakCrypt_1(1);
                    this.setJdbcDriver(jtemp23.decrypt(decryptedJdbcDriver));
                    jtemp24 = (WeakCrypt { }).jinit_WeakCrypt_1(2);
                    this.setName(jtemp24.decrypt(decryptedName));
                    jtemp25 = (WeakCrypt { }).jinit_WeakCrypt_1(3);
                    this.setUserName(jtemp25.decrypt(decryptedUserName));
                    jtemp26 = (WeakCrypt { }).jinit_WeakCrypt_1(4);
                    this.setPassword(jtemp26.decrypt(decryptedPassword));
                    jtemp27 = (WeakCrypt { }).jinit_WeakCrypt_1(5);
                    this.setSchema(jtemp27.decrypt(decryptedSchema));
                    jtemp28 = (WeakCrypt { }).jinit_WeakCrypt_1(6);
                    this.setServer(jtemp28.decrypt(decryptedServer));
                    jtemp29 = (WeakCrypt { }).jinit_WeakCrypt_1(7);
                    this.setPort(jtemp29.decrypt(decryptedPort));
                    stringUtil = StringUtil_getInstance();
                    JR_pop(&jtry4);
                    } else {
                    Throwable jcaught4 = jtry4.exception;
                    jrethrow4 = jcaught4;
                    }
                    jtemp22 = StreamUtil_getInstance();
                    jtemp22.close(iData);
                    if (jrethrow4 != null) JR_throw(jrethrow4);
                }
            } else {
                this.hasRead = false;
                jtemp21 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp21.PRELOADER)) {
                    PreLogUtil_put(JR_concat(JR_ofString(JR_lit("Not a File - Failed Loading: ")), JR_ofString(FILEABPATH.toString())), this, this.commonStrings.LOAD);
                }
            }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp30 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp30.PRELOADERERROR)) {
                PreLogUtil_putOE(JR_concat(JR_ofString(JR_lit("Failed Loading: ")), JR_ofString(FILEABPATH.toString())), this, this.commonStrings.LOAD, e);
            }
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual void setHasRead(bool value)
   {
        this.hasRead = value;
   }
   void updateIfNeeded()
   {
      LogConfigTypeFactory jtemp31;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            if (!this.hasRead) {
                this.hasRead = true;
                this.load();
            }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            jtemp31 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp31.PRELOADERERROR)) {
                PreLogUtil_putOE(this.commonStrings.EXCEPTION, this, JR_lit("updateIfNeeded"), e);
            }
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual JString getName()
   {
      LogConfigTypeFactory jtemp32;
        this.updateIfNeeded();
        jtemp32 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp32.PRELOADER)) {
            PreLogUtil_put(JR_concat(JR_ofString(JR_lit("Name: ")), JR_ofString(DbConnectionInfo::getName())), this, JR_lit("getName"));
        }
        return DbConnectionInfo::getName();
   }
   virtual JString getUserName()
   {
      LogConfigTypeFactory jtemp33;
        this.updateIfNeeded();
        jtemp33 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp33.PRELOADER)) {
            PreLogUtil_put(JR_concat(JR_ofString(JR_lit("Name: ")), JR_ofObject(DbConnectionInfo::getUserName())), this, JR_lit("getUserName"));
        }
        return DbConnectionInfo::getUserName();
   }
   virtual JString getPassword()
   {
        this.updateIfNeeded();
        return DbConnectionInfo::getPassword();
   }
   virtual JString getSchema()
   {
        this.updateIfNeeded();
        return DbConnectionInfo::getSchema();
   }
   virtual JString getServer()
   {
        this.updateIfNeeded();
        return DbConnectionInfo::getServer();
   }
   virtual JString getPort()
   {
        this.updateIfNeeded();
        return DbConnectionInfo::getPort();
   }
};


void DbInitInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


