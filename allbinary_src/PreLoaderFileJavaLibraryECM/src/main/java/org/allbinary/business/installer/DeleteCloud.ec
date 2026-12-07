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
import "AbPath"
import "StringUtil"
import "AbFile"
import "Directory"
import "BasicArrayList"
import "FileUploadData"

public class DeleteCloud : JObject
{
public:
   LogUtil logUtil;

   void jfields_DeleteCloud()
   {
    this.logUtil = LogUtil_getInstance();
   }
   DeleteCloud jinit_DeleteCloud_0()
   {
      jinit_JObject_0();
      jfields_DeleteCloud();
      {
      }
      return this;
   }
   virtual bool delete_(JString prePath, int current, int total)
   {
      AbIOSystem jtemp1;
      StringUtil jtemp2;
      Directory jtemp3;
      JString jtemp4;
      FileUploadData jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp1 = AbIOSystem_getInstance();
            if (jtemp1.isType(JR_lit("com.vobject.appengine.java.io"))) {
                StringMaker stringBuffer;
                AbPath path;
                AbFile file;
                BasicArrayList fileBasicArrayList;
                int size;
                int portion;
                int start;
                int end;
                AbFile nextFile;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(URLGLOBALS_getWebappPath());
                stringBuffer.append(prePath);
                jtemp2 = StringUtil_getInstance();
                path = (AbPath { }).jinit_AbPath_2(stringBuffer.toString(), jtemp2.EMPTY_STRING);
                file = AbFile_createAbFileFromAbPath(path);
                jtemp3 = Directory_getInstance();
                fileBasicArrayList = jtemp3.search_2_AbFileboolean(file, true);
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
                    {
                        JR_Frame jtry2;
                        Throwable jrethrow2 = null;
                        JR_push(&jtry2);
                        if (setjmp(jtry2.buf) == 0) {
                        jtemp5 = FileUploadData_getInstance();
                        jtemp4 = nextFile.getPath();
                        if (jtemp4.indexOf_1(jtemp5.FILE_) < 0) {
                            nextFile.delete_();
                        }
                        JR_pop(&jtry2);
                        } else {
                        Throwable jcaught2 = jtry2.exception;
                        if (JR_isA(jcaught2, class(Exception))) {
                        Exception e = (Exception)jcaught2;
                        }
                        else jrethrow2 = jcaught2;
                        }
                        if (jrethrow2 != null) JR_throw(jrethrow2);
                    }
                } }
                this.logUtil.putF(JR_lit("Deleted Files From Cloud"), this, JR_lit("initialize()"));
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


void DeleteCloud_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


