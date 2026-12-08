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
// package org.allbinary.input.automation.log
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringMaker"
import "BasicArrayList"
import "CommonSeps"
import "ImageOutputData"
import "LongUtil"
import "FileOutputStream"
import "File"

public class FrameLog : JObject
{
public:
   Long frame;
   StringMaker infoStringBuffer;
   StringMaker actionsStringBuffer;

   void jfields_FrameLog()
   {
    this.infoStringBuffer = (StringMaker { }).jinit_StringMaker_0();
    this.actionsStringBuffer = (StringMaker { }).jinit_StringMaker_0();
   }
   FrameLog jinit_FrameLog_1(Long frame)
   {
      jinit_JObject_0();
      jfields_FrameLog();
      {
        this.frame = frame;
      }
      return this;
   }
   virtual void addInfo(JString infoString)
   {
        this.infoStringBuffer.append(infoString);
   }
   virtual void addActions(BasicArrayList vectorOfStrings)
   {
        int size;
        size = vectorOfStrings.size();
        { int index; for (index = 0; index < size; index++) {
            this.addAction(((JString)(vectorOfStrings.get_(index))));
        } }
   }
   virtual void addAction(JString action)
   {
      CommonSeps jtemp4;
        this.actionsStringBuffer.append(action);
        jtemp4 = CommonSeps_getInstance();
        this.actionsStringBuffer.append(jtemp4.NEW_LINE);
   }
   virtual void write()
   {
      JString jtemp5;
      Long jtemp6;
      JString jtemp7;
      JString jtemp8;
        StringMaker filePathStringBuffer;
        JString filePath;
        FileOutputStream fileOutputStream;
        filePathStringBuffer = (StringMaker { }).jinit_StringMaker_0();
        filePathStringBuffer.append((ImageOutputData_jclinit(), ImageOutputData_SAVE_PATH));
        filePathStringBuffer.append(LongUtil_fillIn(this.frame.toString()));
        filePathStringBuffer.append(JR_lit(".txt"));
        filePath = filePathStringBuffer.toString();
        fileOutputStream = (FileOutputStream { }).jinit_FileOutputStream_1((File { }).jinit_File_1(filePath));
        fileOutputStream.write((void *)((FrameLog_jclinit(), FrameLog_frameBytes)));
        jtemp6 = this.getFrame();
        jtemp5 = jtemp6.toString();
        fileOutputStream.write(jtemp5.getBytes());
        fileOutputStream.write(((uint16) '\n'));
        fileOutputStream.write((void *)((FrameLog_jclinit(), FrameLog_info)));
        jtemp7 = this.infoStringBuffer.toString();
        fileOutputStream.write(jtemp7.getBytes());
        fileOutputStream.write(((uint16) '\n'));
        fileOutputStream.write((void *)((FrameLog_jclinit(), FrameLog_actions)));
        jtemp8 = this.actionsStringBuffer.toString();
        fileOutputStream.write(jtemp8.getBytes());
        fileOutputStream.close();
   }
   virtual Long getFrame()
   {
        return this.frame;
   }
};

char * FrameLog_frameBytes;
char * FrameLog_info;
char * FrameLog_actions;

void FrameLog_jclinit()
{
   static bool jdone = false;
      JString jtemp1;
      JString jtemp2;
      JString jtemp3;
   if (jdone) return;
   jdone = true;
   jtemp1 = JString_copy(JR_lit("Frame: "));
    
   FrameLog_frameBytes = jtemp1.getBytes();
   jtemp2 = JString_copy(JR_lit("Info: \n"));
    
   FrameLog_info = jtemp2.getBytes();
   jtemp3 = JString_copy(JR_lit("Actions: \n"));
    
   FrameLog_actions = jtemp3.getBytes();
}


