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
// package org.allbinary.logic.io
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "CommonLabels"
import "AbFile"
import "AbPathData"
import "StringMaker"
import "BufferedWriter"
import "FileWriter"
import "AbFileNativeUtil"

public class BufferedWriterUtil : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   CommonLabels commonLabels;
   JString REMOVING_OLD;

   void jfields_BufferedWriterUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.commonLabels = CommonLabels_getInstance();
    this.REMOVING_OLD = JR_lit("Remove old for overwriting: ");
   }

   BufferedWriterUtil jinit_BufferedWriterUtil_0()
   {
      jinit_JObject_0();
      jfields_BufferedWriterUtil();
      return this;
   }
   virtual void overwrite_2_StringString(JString path, JString data)
   {
      AbPathData jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
        AbFile abFile;
        abFile = AbFile_createAbFile(path);
        if (abFile.exists()) {
            this.logUtil.putF(JR_concat(JR_ofString(this.REMOVING_OLD), JR_ofString(path)), this, this.commonStrings.CREATE);
            abFile.delete_();
        } else {
            JString name;
            AbFile abFileDirectory;
            jtemp1 = AbPathData_getInstance();
            name = jtemp1.removeNameFromPath(path);
            abFileDirectory = AbFile_createAbFile(name);
            if (abFileDirectory.exists()) {
            } else {
                StringMaker stringBuilder;
                bool result;
                stringBuilder = (StringMaker { }).jinit_StringMaker_0();
                jtemp4 = stringBuilder.append(this.commonStrings.CREATE);
                jtemp3 = jtemp4.append(this.commonLabels.COLON_SEP);
                jtemp2 = jtemp3.append(name);
                this.logUtil.putF(jtemp2.toString(), this, this.commonStrings.CREATE);
                result = abFileDirectory.mkdirs();
                stringBuilder.delete_(0, stringBuilder.length());
                jtemp6 = stringBuilder.append(this.commonLabels.RESULT_);
                jtemp5 = jtemp6.appendboolean(result);
                this.logUtil.putF(jtemp5.toString(), this, this.commonStrings.CREATE);
            }
        }
        this.write(abFile, data);
   }
   virtual void overwrite_2_AbFileString(AbFile abFile, JString data)
   {
      AbPathData jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
        if (abFile.exists()) {
            this.logUtil.putF(JR_concat(JR_ofString(this.REMOVING_OLD), JR_ofObject(abFile.getPath())), this, this.commonStrings.CREATE);
            abFile.delete_();
        } else {
            JString name;
            AbFile abFileDirectory;
            jtemp7 = AbPathData_getInstance();
            name = jtemp7.removeNameFromPath(abFile.getAbsolutePath());
            abFileDirectory = AbFile_createAbFile(name);
            if (abFileDirectory.exists()) {
            } else {
                StringMaker stringBuilder;
                bool result;
                stringBuilder = (StringMaker { }).jinit_StringMaker_0();
                jtemp10 = stringBuilder.append(this.commonStrings.CREATE);
                jtemp9 = jtemp10.append(this.commonLabels.COLON_SEP);
                jtemp8 = jtemp9.append(name);
                this.logUtil.putF(jtemp8.toString(), this, this.commonStrings.CREATE);
                result = abFileDirectory.mkdirs();
                stringBuilder.delete_(0, stringBuilder.length());
                jtemp12 = stringBuilder.append(this.commonLabels.RESULT_);
                jtemp11 = jtemp12.appendboolean(result);
                this.logUtil.putF(jtemp11.toString(), this, this.commonStrings.CREATE);
            }
        }
        this.write(abFile, data);
   }
   virtual void write(AbFile abFile, JString data)
   {
        BufferedWriter fileOut;
        fileOut = (BufferedWriter { }).jinit_BufferedWriter_1((FileWriter { }).jinit_FileWriter_1(AbFileNativeUtil_get_(abFile)));
        fileOut.write_3_Stringintint(data, 0, data.length());
        fileOut.newLine();
        fileOut.flush();
   }
};

BufferedWriterUtil BufferedWriterUtil_instance;

void BufferedWriterUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BufferedWriterUtil_instance = (BufferedWriterUtil { }).jinit_BufferedWriterUtil_0();
}

BufferedWriterUtil BufferedWriterUtil_getInstance()
{
        return (BufferedWriterUtil_jclinit(), BufferedWriterUtil_instance);
}


