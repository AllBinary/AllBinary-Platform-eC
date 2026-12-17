/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.logic.io.file
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "NullOutputStream"
import "OutputStream"
import "NullWriter"
import "Writer"
import "NullReader"
import "Reader"
import "CommonStrings"
import "NullUtil"
import "StreamUtil"
import "BasicArrayList"
import "InputStream"
import "BasicArrayListD"
import "ByteArrayOutputStream"
import "StringMaker"

public class SimpleFileUtil : JObject
{
public:
   LogUtil logUtil;
   Writer NULL_WRITER;
   Reader NULL_READER;
   CommonStrings commonStrings;
   NullUtil nullUtil;
   StreamUtil streamUtil;

   void jfields_SimpleFileUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.NULL_WRITER = SimpleFileUtil_nullWriter();
    this.NULL_READER = SimpleFileUtil_nullReader();
    this.commonStrings = CommonStrings_getInstance();
    this.nullUtil = NullUtil_getInstance();
    this.streamUtil = StreamUtil_getInstance();
   }

   SimpleFileUtil jinit_SimpleFileUtil_0()
   {
      jinit_JObject_0();
      jfields_SimpleFileUtil();
      return this;
   }
   virtual BasicArrayList loadFileAsList(InputStream inputStream, int max, char * byteArray1)
   {
        return this.loadFileAsListReturnLine(inputStream, max, (void *)(byteArray1), 0);
   }
   virtual BasicArrayList loadFileAsListReturnLine(InputStream inputStream, int max, char * byteArray1, int includeReturnLine)
   {
        BasicArrayList stringList;
        char * byteArray;
        int size;
        int index;
        int startIndex;
        int returnLine;
        stringList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        if (inputStream == null) {
            return stringList;
        }
        byteArray = this.nullUtil.NULL_BYTE_ARRAY;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            ByteArrayOutputStream outputStream2;
            outputStream2 = (ByteArrayOutputStream { }).jinit_ByteArrayOutputStream_1(max);
            byteArray = (void *)(this.streamUtil.getByteArray(inputStream, outputStream2, (void *)(byteArray1)));
            this.streamUtil.close(inputStream);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.streamUtil.close(inputStream);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
        if (byteArray == null) {
            return stringList;
        }
        size = JR_len(byteArray);
        index = 0;
        startIndex = 0;
        returnLine = 0;
        while (index < size) {
            JString s;
            startIndex = index;
            while (index < size - 1 && byteArray[JR_index((void *)(byteArray), index)] != ((char) ((uint16) '\n'))) {
                index++;
            }
            if (includeReturnLine == 0) {
                if (index > 0 && byteArray[JR_index((void *)(byteArray), index - 1)] == ((char) ((uint16) '\r'))) {
                    returnLine = 1;
                } else {
                    returnLine = 0;
                }
            }
            s = JString_fromBytes((void *)(byteArray), startIndex, (index + includeReturnLine - returnLine - startIndex));
            stringList.add(s);
            index++;
        }
        return stringList;
   }
   virtual JString createStringFromArrayOfStrings(JString * stringArray)
   {
        StringMaker stringMaker;
        int size;
        stringMaker = (StringMaker { }).jinit_StringMaker_0();
        size = JR_len(stringArray);
        { int index; for (index = 0; index < size; index++) {
            stringMaker.append(stringArray[JR_index((void *)(stringArray), index)]);
        } }
        return stringMaker.toString();
   }
};

SimpleFileUtil SimpleFileUtil_instance;

void SimpleFileUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SimpleFileUtil_instance = (SimpleFileUtil { }).jinit_SimpleFileUtil_0();
}

SimpleFileUtil SimpleFileUtil_getInstance()
{
        return (SimpleFileUtil_jclinit(), SimpleFileUtil_instance);
}

OutputStream SimpleFileUtil_nullOutputStream()
{
        return (NullOutputStream_jclinit(), NullOutputStream_NULL_OUTPUT_STREAM);
}

Writer SimpleFileUtil_nullWriter()
{
        return (NullWriter_jclinit(), NullWriter_NULL_WRITER);
}

Reader SimpleFileUtil_nullReader()
{
        return (NullReader_jclinit(), NullReader_NULL_READER);
}


