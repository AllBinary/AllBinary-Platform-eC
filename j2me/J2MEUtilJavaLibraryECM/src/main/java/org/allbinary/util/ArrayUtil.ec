// Generated Code Do Not Modify
// package org.allbinary.util
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MathUtil"
import "StringMaker"
import "CommonSeps"
import "StringUtil"

public class ArrayUtil : JObject
{
public:
   MathUtil mathUtil;

   void jfields_ArrayUtil()
   {
    this.mathUtil = MathUtil_getInstance();
   }

   ArrayUtil jinit_ArrayUtil_0()
   {
      jinit_JObject_0();
      jfields_ArrayUtil();
      return this;
   }
   virtual JObject * copyOf(JObject * original, int newLength)
   {
        return this.copyOfType((void *)(original), newLength, JR_arrayClass(original));
   }
   virtual JObject * copyOfType(JObject * original, int newLength, JClass newType)
   {
        JObject * copy;
        copy = ((JObject *) JR_newArray(sizeof(JObject), newLength));
        JR_arraycopy((void *)(original), 0, (void *)(copy), 0, this.mathUtil.min(JR_len(original), newLength));
        return copy;
   }
   virtual char * copyOfbyte(char * original, int newLength)
   {
        char * copy;
        copy = ((char *) JR_newArray(sizeof(char), newLength));
        JR_arraycopy((void *)(original), 0, (void *)(copy), 0, this.mathUtil.min(JR_len(original), newLength));
        return copy;
   }
   virtual short * copyOfshort(short * original, int newLength)
   {
        short * copy;
        copy = ((short *) JR_newArray(sizeof(short), newLength));
        JR_arraycopy((void *)(original), 0, (void *)(copy), 0, this.mathUtil.min(JR_len(original), newLength));
        return copy;
   }
   virtual int * copyOfint(int * original, int newLength)
   {
        int * copy;
        copy = ((int *) JR_newArray(sizeof(int), newLength));
        JR_arraycopy((void *)(original), 0, (void *)(copy), 0, this.mathUtil.min(JR_len(original), newLength));
        return copy;
   }
   virtual int64 * copyOflong(int64 * original, int newLength)
   {
        int64 * copy;
        copy = ((int64 *) JR_newArray(sizeof(int64), newLength));
        JR_arraycopy((void *)(original), 0, (void *)(copy), 0, this.mathUtil.min(JR_len(original), newLength));
        return copy;
   }
   virtual uint16 * copyOfchar(uint16 * original, int newLength)
   {
        uint16 * copy;
        copy = ((uint16 *) JR_newArray(sizeof(uint16), newLength));
        JR_arraycopy((void *)(original), 0, (void *)(copy), 0, this.mathUtil.min(JR_len(original), newLength));
        return copy;
   }
   virtual float * copyOffloat(float * original, int newLength)
   {
        float * copy;
        copy = ((float *) JR_newArray(sizeof(float), newLength));
        JR_arraycopy((void *)(original), 0, (void *)(copy), 0, this.mathUtil.min(JR_len(original), newLength));
        return copy;
   }
   virtual double * copyOfdouble(double * original, int newLength)
   {
        double * copy;
        copy = ((double *) JR_newArray(sizeof(double), newLength));
        JR_arraycopy((void *)(original), 0, (void *)(copy), 0, this.mathUtil.min(JR_len(original), newLength));
        return copy;
   }
   virtual bool * copyOfboolean(bool * original, int newLength)
   {
        bool * copy;
        copy = ((bool *) JR_newArray(sizeof(bool), newLength));
        JR_arraycopy((void *)(original), 0, (void *)(copy), 0, this.mathUtil.min(JR_len(original), newLength));
        return copy;
   }
   virtual void reverse(int * intArray)
   {
        int length;
        int temp;
        int size;
        length = JR_len(intArray) - 1;
        temp = 0;
        size = length / 2;
        { int index; for (index = 0; index <= size; index++) {
            temp = intArray[JR_index((void *)(intArray), index)];
            intArray[JR_index((void *)(intArray), index)] = intArray[JR_index((void *)(intArray), length - index)];
            intArray[JR_index((void *)(intArray), length - index)] = temp;
        } }
   }
   virtual void flip(int * intArray, int width, int height)
   {
        int length;
        int temp;
        int index;
        int rowIndex;
        length = height - 1;
        temp = 0;
        index = 0;
        rowIndex = 0;
        { int y; for (y = 0; y <= length / 2; y++) {
            { int x; for (x = 0; x < width; x++) {
                rowIndex = ((length - y) * width);
                index = x + (y * width);
                temp = intArray[JR_index((void *)(intArray), index)];
                intArray[JR_index((void *)(intArray), index)] = intArray[JR_index((void *)(intArray), rowIndex + x)];
                intArray[JR_index((void *)(intArray), rowIndex + x)] = temp;
            } }
        } }
   }
   virtual JString toStringFromTwoDimensionaArray(int * * twoDimensionalIntArray)
   {
        StringMaker stringBuffer;
        CommonSeps commonSeps;
        int endIndex;
        int endIndex2;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        commonSeps = CommonSeps_getInstance();
        endIndex = JR_len(twoDimensionalIntArray);
        endIndex2 = JR_len(twoDimensionalIntArray[JR_index((void *)(twoDimensionalIntArray), 0)]);
        { int index; for (index = 0; index < endIndex; index++) {
            stringBuffer.append(commonSeps.BRACE_OPEN);
            { int index2; for (index2 = 0; index2 < endIndex2; index2++) {
                stringBuffer.appendint(((int) twoDimensionalIntArray[JR_index((void *)(twoDimensionalIntArray), index)][index2]));
                stringBuffer.append(commonSeps.COMMA_SEP);
            } }
            stringBuffer.append(commonSeps.BRACE_CLOSE);
            stringBuffer.append(commonSeps.NEW_LINE);
        } }
        return stringBuffer.toString();
   }
   virtual JString toStringFromObjectArray(JObject * objectArray)
   {
      StringUtil jtemp1;
        StringMaker stringBuffer;
        CommonSeps commonSeps;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        commonSeps = CommonSeps_getInstance();
        { int index; for (index = 0; index < JR_len(objectArray); index++) {
            jtemp1 = StringUtil_getInstance();
            stringBuffer.append(jtemp1.toString1(objectArray[JR_index((void *)(objectArray), index)]));
            stringBuffer.append(commonSeps.COMMA_SEP);
        } }
        return stringBuffer.toString();
   }
   virtual JString toStringFromByteArray(char * byteArray)
   {
        StringMaker stringBuffer;
        CommonSeps commonSeps;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        commonSeps = CommonSeps_getInstance();
        { int index; for (index = 0; index < JR_len(byteArray); index++) {
            stringBuffer.appendbyte(byteArray[JR_index((void *)(byteArray), index)]);
            stringBuffer.append(commonSeps.COMMA_SEP);
        } }
        return stringBuffer.toString();
   }
};

ArrayUtil ArrayUtil_instance;

void ArrayUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ArrayUtil_instance = (ArrayUtil { }).jinit_ArrayUtil_0();
}

ArrayUtil ArrayUtil_getInstance()
{
        return (ArrayUtil_jclinit(), ArrayUtil_instance);
}


