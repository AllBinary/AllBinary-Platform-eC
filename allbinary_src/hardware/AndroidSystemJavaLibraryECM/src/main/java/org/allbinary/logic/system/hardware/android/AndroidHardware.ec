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
// package org.allbinary.logic.system.hardware.android
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HardwareInterface"
import "LogUtil"
import "CommonStrings"
import "BasicArrayListD"
import "BasicArrayList"
import "NullCloseable"
import "Closeable"
import "FileReader"
import "LineNumberReader"
import "UnknownHardware"
import "HardwareComponentInterface"
import "StringMaker"
import "CommonSeps"
import "StdUtil"
import "ABHashtable"

public class AndroidHardware : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   BasicArrayList componentInterfaceVector;
   JString PROC_BUS_INPUT_DIRECTORY;
   JString DEVICES;
   int MINHARDWARE;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "HardwareInterface") || JObject::jimplements(jname);
   }

   void jfields_AndroidHardware()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.componentInterfaceVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.PROC_BUS_INPUT_DIRECTORY = JR_lit("/proc/bus/input/");
    this.DEVICES = JR_concat(JR_ofString(this.PROC_BUS_INPUT_DIRECTORY), JR_ofString(JR_lit("devices/")));
    this.MINHARDWARE = 3;
   }
   AndroidHardware jinit_AndroidHardware_0()
   {
      jinit_JObject_0();
      jfields_AndroidHardware();
      {
        int size;
        this.init(this.DEVICES);
        size = this.componentInterfaceVector.size();
        if (size < this.MINHARDWARE) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Not Enough Data For A Valid License On Linux")));
        }
      }
      return this;
   }
   void init(JString filePath)
   {
        JObject lineNumberReader;
        lineNumberReader = (NullCloseable_jclinit(), NullCloseable_NULL_CLOSEABLE);
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            lineNumberReader = this.get_(filePath);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(JR_concat(JR_ofString(JR_lit("Hardware Data: ")), JR_ofString(this.toString())), this, this.commonStrings.INIT, e);
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (lineNumberReader != null) {
                ((void (*)(void *))JR_method(lineNumberReader, "close"))(lineNumberReader);
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   LineNumberReader get_(JString filePath)
   {
        FileReader pciFile;
        LineNumberReader lineNumberReader;
        JString nextLine;
        this.componentInterfaceVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        pciFile = (FileReader { }).jinit_FileReader_1(filePath);
        lineNumberReader = (LineNumberReader { }).jinit_LineNumberReader_1(pciFile);
        this.logUtil.putF(JR_lit("File Found"), this, this.commonStrings.CONSTRUCTOR);
        nextLine = lineNumberReader.readLine();
        while (nextLine != null) {
            nextLine = lineNumberReader.readLine();
            this.componentInterfaceVector.add((UnknownHardware { }).jinit_UnknownHardware_1(nextLine));
        }
        return lineNumberReader;
   }
   virtual JObject getComponent(int index)
   {
        return ((JObject)(this.componentInterfaceVector.get_(index)));
   }
   virtual JString toString()
   {
      CommonSeps jtemp1;
        StringMaker stringBuilder;
        int size;
        stringBuilder = (StringMaker { }).jinit_StringMaker_0();
        size = this.componentInterfaceVector.size();
        { int index; for (index = 0; index < size; index++) {
            JObject componentInterface;
            componentInterface = ((JObject)(this.componentInterfaceVector.get_(index)));
            stringBuilder.append(((JString)((void * (*)(void *))JR_method(componentInterface, "toString"))(componentInterface)));
            jtemp1 = CommonSeps_getInstance();
            stringBuilder.append(jtemp1.NEW_LINE);
        } }
        return stringBuilder.toString();
   }
   virtual bool compareTo(JObject hardwareInterface)
   {
        return true;
   }
   virtual ABHashtable difference(JObject hardwareInterface)
   {
      StdUtil jtemp2;
        jtemp2 = StdUtil_getInstance();
        return jtemp2.NULL_TABLE;
   }
};


void AndroidHardware_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


