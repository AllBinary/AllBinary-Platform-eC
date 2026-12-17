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
// package org.allbinary.logic.java.byteutil
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class ByteUtil : JObject
{
public:
   ByteUtil jinit_ByteUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual char * xor(char * array, char mask)
   {
        char * bytes;
        int size;
        int index;
        char currentByte;
        bytes = ((char *) JR_newArray(sizeof(char), JR_len(array)));
        size = JR_len(array);
        index = 0;
        currentByte = 0;
        while (index < size) {
            currentByte = array[JR_index((void *)(array), index)];
            bytes[JR_index((void *)(bytes), index)] = ((char) (currentByte ^ mask));
            index++;
        }
        return bytes;
   }
   virtual char * not(char * array)
   {
        char * bytes;
        int size;
        int index;
        bytes = ((char *) JR_newArray(sizeof(char), JR_len(array)));
        size = JR_len(array);
        index = 0;
        while (index < size) {
            bytes[JR_index((void *)(bytes), index)] = ((char) (~array[JR_index((void *)(array), index)]));
            index++;
        }
        return bytes;
   }
   virtual char * xorByte(char * array, int index)
   {
        char mask;
        mask = 0;
        if (index == 0) {
            mask = 1;
        }
        if (index == 1) {
            mask = 2;
        }
        if (index == 2) {
            mask = 4;
        }
        if (index == 3) {
            mask = 8;
        }
        if (index == 4) {
            mask = 16;
        }
        if (index == 5) {
            mask = 32;
        }
        if (index == 6) {
            mask = 64;
        }
        if (index == 7) {
            mask = ((char) (-127));
        }
        return this.xor((void *)(array), mask);
   }
   virtual bool compare(char * newByteArray, char * oldByteArray)
   {
        int size;
        if (JR_len(newByteArray) != JR_len(oldByteArray)) {
            return false;
        } else {
        }
        size = JR_len(newByteArray);
        { int index; for (index = 0; index < size; index++) {
            if (newByteArray[JR_index((void *)(newByteArray), index)] != oldByteArray[JR_index((void *)(oldByteArray), index)]) {
                return false;
            }
        } }
        return true;
   }
   virtual bool compareWithStats(char * newByteArray, int newSize, char * oldByteArray, int * stats)
   {
        int size;
        if (newSize != JR_len(oldByteArray)) {
            stats[JR_index((void *)(stats), 0)] = -1;
            stats[JR_index((void *)(stats), 2)] = newSize;
            stats[JR_index((void *)(stats), 3)] = JR_len(oldByteArray);
            return false;
        } else {
            stats[JR_index((void *)(stats), 0)] = newSize;
        }
        stats[JR_index((void *)(stats), 1)] = 0;
        size = newSize;
        { int index; for (index = 0; index < size; index++) {
            if (newByteArray[JR_index((void *)(newByteArray), index)] != oldByteArray[JR_index((void *)(oldByteArray), index)]) {
                return false;
            }
            stats[JR_index((void *)(stats), 1)]++;
        } }
        return true;
   }
};

ByteUtil ByteUtil_instance;

void ByteUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ByteUtil_instance = (ByteUtil { }).jinit_ByteUtil_0();
}

ByteUtil ByteUtil_getInstance()
{
        return (ByteUtil_jclinit(), ByteUtil_instance);
}


