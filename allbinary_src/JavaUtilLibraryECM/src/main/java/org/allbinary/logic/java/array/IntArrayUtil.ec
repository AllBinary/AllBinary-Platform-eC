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
// package org.allbinary.logic.java.array
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringMaker"

public class IntArrayUtil : JObject
{
public:
   IntArrayUtil jinit_IntArrayUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void IntArrayUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JString IntArrayUtil_toString1(int * array)
{
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        { int index; for (index = 0; index < JR_len(array); index++) {
            stringBuffer.appendint(array[index]);
            if (index < JR_len(array)) {
                stringBuffer.append(JR_lit(", "));
            }
        } }
        return stringBuffer.toString();
}

JString IntArrayUtil_toString1(int * * array)
{
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        { int index; for (index = 0; index < JR_len(array); index++) {
            stringBuffer.append(JR_lit("{"));
            { int index2; for (index2 = 0; index2 < JR_len(array[index]); index2++) {
                stringBuffer.appendint(((int) array[index][index2]));
                if (index2 < JR_len(array[index]) - 1) {
                    stringBuffer.append(JR_lit(", "));
                }
            } }
            stringBuffer.append(JR_lit("}"));
            if (index < JR_len(array) - 1) {
                stringBuffer.append(JR_lit(", \n"));
            }
        } }
        return stringBuffer.toString();
}

JString IntArrayUtil_toString1(int * * * array)
{
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        { int index; for (index = 0; index < JR_len(array); index++) {
            stringBuffer.append(JR_lit("{"));
            { int index2; for (index2 = 0; index2 < JR_len(array[index]); index2++) {
                stringBuffer.append(JR_lit("{"));
                { int index3; for (index3 = 0; index3 < JR_len(array[index][index2]); index3++) {
                    stringBuffer.appendint(((int) array[index][index2][index3]));
                    if (index3 < JR_len(array[index][index2]) - 1) {
                        stringBuffer.append(JR_lit(", "));
                    }
                } }
                stringBuffer.append(JR_lit("}"));
                if (index2 < JR_len(array[index]) - 1) {
                    stringBuffer.append(JR_lit(", "));
                }
            } }
            stringBuffer.append(JR_lit("}"));
            if (index < JR_len(array) - 1) {
                stringBuffer.append(JR_lit(", \n"));
            }
        } }
        return stringBuffer.toString();
}


