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
// package org.allbinary.business.installer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "AbIOSystem"
import "StringMaker"
import "URLGLOBALS"
import "PATH_GLOBALS"
import "AbPath"
import "StringUtil"
import "AbFile"
import "Directory"
import "BasicArrayList"
import "FileUtil"

public class InitializeCloud : JObject
{
public:
   LogUtil logUtil;

   void jfields_InitializeCloud()
   {
    this.logUtil = LogUtil_getInstance();
   }
   InitializeCloud jinit_InitializeCloud_0()
   {
      jinit_JObject_0();
      jfields_InitializeCloud();
      {
      }
      return this;
   }
   virtual bool initialize(JString cloud, bool overwriteNewer, bool overwriteAll, int current, int total)
   {
      AbIOSystem jtemp1;
      PATH_GLOBALS jtemp2;
      StringUtil jtemp3;
      StringUtil jtemp4;
      Directory jtemp5;
      FileUtil jtemp6;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp1 = AbIOSystem_getInstance();
            if (jtemp1.isType(JR_lit("com.vobject.appengine.java.io"))) {
                StringMaker stringBuffer;
                AbPath path;
                AbPath realPath;
                AbFile file;
                BasicArrayList fileBasicArrayList;
                int size;
                int portion;
                int start;
                int end;
                AbFile nextFile;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(URLGLOBALS_getWebappPath());
                stringBuffer.append(cloud);
                jtemp2 = PATH_GLOBALS_getInstance();
                stringBuffer.append(jtemp2.DATA_PATH);
                jtemp3 = StringUtil_getInstance();
                path = (AbPath { }).jinit_AbPath_2(stringBuffer.toString(), jtemp3.EMPTY_STRING);
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append(URLGLOBALS_getWebappPath());
                jtemp4 = StringUtil_getInstance();
                realPath = (AbPath { }).jinit_AbPath_2(stringBuffer.toString(), jtemp4.EMPTY_STRING);
                file = AbFile_createAbFileFromAbPath(path);
                jtemp5 = Directory_getInstance();
                fileBasicArrayList = jtemp5.search_2_AbFileboolean(file, true);
                size = fileBasicArrayList.size();
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append(JR_lit("Searched: "));
                stringBuffer.append(path.toFileSystemString());
                stringBuffer.append(JR_lit(" BasicArrayList: "));
                stringBuffer.appendint(size);
                portion = size / total + 1;
                start = portion * current;
                end = start + portion;
                if (end > size) {
                    end = size;
                }
                stringBuffer.append(JR_lit(" Section: "));
                stringBuffer.appendint(start);
                stringBuffer.append(JR_lit(" - "));
                stringBuffer.appendint(end);
                this.logUtil.putF(stringBuffer.toString(), this, JR_lit("initialize()"));
                nextFile = null;
                { int index; for (index = start; index < end; index++) {
                    nextFile = ((AbFile)(fileBasicArrayList.get_(index)));
                    if (nextFile.isDirectory()) {
                    } else {
                        jtemp6 = FileUtil_getInstance();
                        jtemp6.copyToCloud_6(nextFile, path, realPath, cloud, overwriteNewer, overwriteAll);
                    }
                } }
                this.logUtil.putF(JR_lit("Copied Files To Cloud"), this, JR_lit("initialize()"));
            }
            { bool jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(JR_lit("Unable to copy installer files into cloud"), this, JR_lit("initialize()"), e);
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

JString InitializeCloud_CLOUD;
JString InitializeCloud_CLOUD_UPDATE;

void InitializeCloud_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InitializeCloud_CLOUD = JR_lit("cloud/");
   
   InitializeCloud_CLOUD_UPDATE = JR_lit("cloudupdate/");
}


