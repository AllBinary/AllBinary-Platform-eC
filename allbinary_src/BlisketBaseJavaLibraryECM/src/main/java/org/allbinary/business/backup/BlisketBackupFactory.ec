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
// package org.allbinary.business.backup
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "StringUtil"
import "CommonStrings"
import "Directory"
import "AbPath"
import "AbFile"
import "BasicArrayList"
import "StringMaker"
import "URLGLOBALS"
import "PATH_GLOBALS"
import "BasicArrayListD"
import "StoreFrontsEntityFactory"
import "StoreFrontsEntity"
import "PreLogUtil"
import "StoreFrontInterface"
import "ZipFileUtil"

public class BlisketBackupFactory : JObject
{
public:
   LogUtil logUtil;
   StringUtil stringUtil;
   CommonStrings commonStrings;
   Directory directory;

   void jfields_BlisketBackupFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.stringUtil = StringUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.directory = Directory_getInstance();
   }

   BlisketBackupFactory jinit_BlisketBackupFactory_0()
   {
      jinit_JObject_0();
      jfields_BlisketBackupFactory();
      return this;
   }
   BasicArrayList getFileBasicArrayList(JString pathString)
   {
        AbPath path;
        AbFile file;
        path = (AbPath { }).jinit_AbPath_2(pathString, this.stringUtil.EMPTY_STRING);
        file = AbFile_createAbFileFromAbPath(path);
        return this.directory.search_2_AbFileboolean(file, true);
   }
   virtual void backup_0()
   {
      PATH_GLOBALS jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            StringMaker stringBuffer;
            JString backupPath;
            AbPath path;
            BasicArrayList fileBasicArrayList;
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("backup()"));
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(URLGLOBALS_getWebappPath());
            jtemp1 = PATH_GLOBALS_getInstance();
            stringBuffer.append(jtemp1.BACKUP_PATH);
            backupPath = stringBuffer.toString();
            path = (AbPath { }).jinit_AbPath_2(backupPath, this.stringUtil.EMPTY_STRING);
            fileBasicArrayList = this.getFileBasicArrayList(backupPath);
            this.backup_2(fileBasicArrayList, JR_concat(JR_ofString(path.toFileSystemString()), JR_ofString(JR_lit("backup.zip"))));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("backup()"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void backupViews()
   {
      PATH_GLOBALS jtemp2;
      StoreFrontsEntityFactory jtemp3;
      PATH_GLOBALS jtemp4;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            JString backupPath;
            AbPath path;
            BasicArrayList fileBasicArrayList;
            StoreFrontsEntity storeFrontsEntity;
            BasicArrayList storeFrontNamesBasicArrayList;
            int size;
            JString nextStore;
            JString viewsPath;
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("backupViews()"));
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(URLGLOBALS_getWebappPath());
            jtemp2 = PATH_GLOBALS_getInstance();
            stringBuffer.append(jtemp2.BACKUP_PATH);
            backupPath = stringBuffer.toString();
            path = (AbPath { }).jinit_AbPath_2(backupPath, this.stringUtil.EMPTY_STRING);
            fileBasicArrayList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            jtemp3 = StoreFrontsEntityFactory_getInstance();
            storeFrontsEntity = jtemp3.getStoreFrontsEntityInstance();
            storeFrontNamesBasicArrayList = storeFrontsEntity.getStoreFrontNames();
            size = storeFrontNamesBasicArrayList.size();
            nextStore = null;
            viewsPath = null;
            { int index; for (index = 0; index < size; index++) {
                nextStore = ((JString)(storeFrontNamesBasicArrayList.get_(index)));
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append(URLGLOBALS_getWebappPath());
                jtemp4 = PATH_GLOBALS_getInstance();
                stringBuffer.append(jtemp4.VIEWS_PATH);
                stringBuffer.append(nextStore);
                viewsPath = stringBuffer.toString();
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append(JR_lit("Backup Store Views: "));
                stringBuffer.append(nextStore);
                stringBuffer.append(JR_lit(" from: "));
                stringBuffer.append(viewsPath);
                PreLogUtil_put(stringBuffer.toString(), this, JR_lit("backupViews()"));
                fileBasicArrayList.addAllList(this.getFileBasicArrayList(viewsPath));
            } }
            this.backup_2(fileBasicArrayList, JR_concat(JR_ofString(path.toFileSystemString()), JR_ofString(JR_lit("backupViews.zip"))));
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("backupViews()"), e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual void backupResources()
   {
      PATH_GLOBALS jtemp5;
      StoreFrontsEntityFactory jtemp6;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            StringMaker stringBuffer;
            JString backupPath;
            AbPath path;
            BasicArrayList fileBasicArrayList;
            StoreFrontsEntity storeFrontsEntity;
            BasicArrayList storeFrontNamesBasicArrayList;
            int size;
            JString nextStore;
            JObject storeFrontInterface;
            JString resourcesPath;
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("backupResources()"));
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(URLGLOBALS_getWebappPath());
            jtemp5 = PATH_GLOBALS_getInstance();
            stringBuffer.append(jtemp5.BACKUP_PATH);
            backupPath = stringBuffer.toString();
            path = (AbPath { }).jinit_AbPath_2(backupPath, this.stringUtil.EMPTY_STRING);
            fileBasicArrayList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            jtemp6 = StoreFrontsEntityFactory_getInstance();
            storeFrontsEntity = jtemp6.getStoreFrontsEntityInstance();
            storeFrontNamesBasicArrayList = storeFrontsEntity.getStoreFrontNames();
            size = storeFrontNamesBasicArrayList.size();
            nextStore = null;
            storeFrontInterface = null;
            resourcesPath = null;
            { int index; for (index = 0; index < size; index++) {
                nextStore = ((JString)(storeFrontNamesBasicArrayList.get_(index)));
                storeFrontInterface = storeFrontsEntity.getStoreFrontInterface(nextStore);
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append(URLGLOBALS_getWebappPath());
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getCurrentHostNamePath"))(storeFrontInterface)));
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getCategoryPath"))(storeFrontInterface)));
                resourcesPath = stringBuffer.toString();
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append(JR_lit("Backup Store Resrouces: "));
                stringBuffer.append(nextStore);
                stringBuffer.append(JR_lit(" from: "));
                stringBuffer.append(resourcesPath);
                PreLogUtil_put(stringBuffer.toString(), this, JR_lit("backupResources()"));
                fileBasicArrayList.addAllList(this.getFileBasicArrayList(resourcesPath));
            } }
            this.backup_2(fileBasicArrayList, JR_concat(JR_ofString(path.toFileSystemString()), JR_ofString(JR_lit("backupResources.zip"))));
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("backupResources()"), e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual void backupJsps()
   {
      PATH_GLOBALS jtemp7;
      StoreFrontsEntityFactory jtemp8;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            StringMaker stringBuffer;
            JString backupPath;
            AbPath path;
            BasicArrayList fileBasicArrayList;
            StoreFrontsEntity storeFrontsEntity;
            BasicArrayList storeFrontNamesBasicArrayList;
            int size;
            JString nextStore;
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("backupJsps()"));
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(URLGLOBALS_getWebappPath());
            jtemp7 = PATH_GLOBALS_getInstance();
            stringBuffer.append(jtemp7.BACKUP_PATH);
            backupPath = stringBuffer.toString();
            path = (AbPath { }).jinit_AbPath_2(backupPath, this.stringUtil.EMPTY_STRING);
            fileBasicArrayList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            jtemp8 = StoreFrontsEntityFactory_getInstance();
            storeFrontsEntity = jtemp8.getStoreFrontsEntityInstance();
            storeFrontNamesBasicArrayList = storeFrontsEntity.getStoreFrontNames();
            size = storeFrontNamesBasicArrayList.size();
            nextStore = null;
            { int index; for (index = 0; index < size; index++) {
                nextStore = ((JString)(storeFrontNamesBasicArrayList.get_(index)));
                PreLogUtil_put(JR_concat(JR_ofString(JR_lit("Backup Store Jsps: ")), JR_ofString(nextStore)), this, JR_lit("backupJsps()"));
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append(URLGLOBALS_getWebappPath());
                stringBuffer.append(nextStore);
                fileBasicArrayList.addAllList(this.getFileBasicArrayList(stringBuffer.toString()));
            } }
            this.backup_2(fileBasicArrayList, JR_concat(JR_ofString(path.toFileSystemString()), JR_ofString(JR_lit("backupJsps.zip"))));
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("backupJsps()"), e);
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual void backup_2(BasicArrayList fileBasicArrayList, JString zipFile)
   {
      ZipFileUtil jtemp9;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append(JR_lit("ZipFile: "));
            stringBuffer.append(zipFile);
            stringBuffer.append(JR_lit(" BasicArrayList: "));
            stringBuffer.appendint(fileBasicArrayList.size());
            PreLogUtil_put(JR_concat(JR_ofString(JR_lit("Creating Backup Zip File: ")), JR_ofString(stringBuffer.toString())), this, JR_lit("backup()"));
            jtemp9 = ZipFileUtil_getInstance();
            jtemp9.create(zipFile, fileBasicArrayList);
            this.logUtil.putF(JR_lit("Created Backup Zip File"), this, JR_lit("backup()"));
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("backup()"), e);
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
};

BlisketBackupFactory BlisketBackupFactory_instance;

void BlisketBackupFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BlisketBackupFactory_instance = (BlisketBackupFactory { }).jinit_BlisketBackupFactory_0();
}

BlisketBackupFactory BlisketBackupFactory_getInstance()
{
        return (BlisketBackupFactory_jclinit(), BlisketBackupFactory_instance);
}


