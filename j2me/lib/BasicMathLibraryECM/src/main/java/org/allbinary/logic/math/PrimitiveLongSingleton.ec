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
// package org.allbinary.logic.math
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringMaker"

public class PrimitiveLongSingleton : JObject
{
public:
   uint16 * UNK;
   char * NUMBER_ARRAY;
   uint16 * NUMBER_CHAR_ARRAY;
   uint16 * * NUMBER_CHAR_ARRAYS;
   uint16 * ZERO;

   void jfields_PrimitiveLongSingleton()
   {
    this.UNK = ((uint16 *) JR_arrayOfInt(sizeof(uint16), 3, ((uint16) 'U'), ((uint16) 'n'), ((uint16) 'k')));
    this.NUMBER_ARRAY = ((char *) JR_arrayOfInt(sizeof(char), 10, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9));
    this.NUMBER_CHAR_ARRAY = ((uint16 *) JR_arrayOfInt(sizeof(uint16), 10, ((uint16) '0'), ((uint16) '1'), ((uint16) '2'), ((uint16) '3'), ((uint16) '4'), ((uint16) '5'), ((uint16) '6'), ((uint16) '7'), ((uint16) '8'), ((uint16) '9')));
    this.NUMBER_CHAR_ARRAYS = ((uint16 * *) JR_arrayOfRef(10, ((uint16 *) JR_arrayOfInt(sizeof(uint16), 1, ((uint16) '0'))), ((uint16 *) JR_arrayOfInt(sizeof(uint16), 1, ((uint16) '1'))), ((uint16 *) JR_arrayOfInt(sizeof(uint16), 1, ((uint16) '2'))), ((uint16 *) JR_arrayOfInt(sizeof(uint16), 1, ((uint16) '3'))), ((uint16 *) JR_arrayOfInt(sizeof(uint16), 1, ((uint16) '4'))), ((uint16 *) JR_arrayOfInt(sizeof(uint16), 1, ((uint16) '5'))), ((uint16 *) JR_arrayOfInt(sizeof(uint16), 1, ((uint16) '6'))), ((uint16 *) JR_arrayOfInt(sizeof(uint16), 1, ((uint16) '7'))), ((uint16 *) JR_arrayOfInt(sizeof(uint16), 1, ((uint16) '8'))), ((uint16 *) JR_arrayOfInt(sizeof(uint16), 1, ((uint16) '9')))));
    this.ZERO = ((uint16 *) JR_arrayOfInt(sizeof(uint16), 1, this.NUMBER_CHAR_ARRAY[JR_index((void *)(this.NUMBER_CHAR_ARRAY), 0)]));
   }

   PrimitiveLongSingleton jinit_PrimitiveLongSingleton_0()
   {
      jinit_JObject_0();
      jfields_PrimitiveLongSingleton();
      return this;
   }
   virtual char getNumberFromChar(uint16 numberAsChar)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
        int size;
        size = JR_len(this.NUMBER_CHAR_ARRAY);
        { int index; for (index = 0; index < size; index++) {
            if (this.NUMBER_CHAR_ARRAY[JR_index((void *)(this.NUMBER_CHAR_ARRAY), index)] == numberAsChar) {
                return this.NUMBER_ARRAY[JR_index((void *)(this.NUMBER_ARRAY), index)];
            }
        } }
        jtemp3 = (StringMaker { }).jinit_StringMaker_0();
        jtemp2 = jtemp3.append(JR_lit("numberAsChar was not in array: "));
        jtemp1 = jtemp2.appendchar(numberAsChar);
        JR_throw((Exception { }).jinit_Exception_1(jtemp1.toString()));
   }
};

PrimitiveLongSingleton PrimitiveLongSingleton_instance;

void PrimitiveLongSingleton_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PrimitiveLongSingleton_instance = (PrimitiveLongSingleton { }).jinit_PrimitiveLongSingleton_0();
}

PrimitiveLongSingleton PrimitiveLongSingleton_getInstance()
{
        return (PrimitiveLongSingleton_jclinit(), PrimitiveLongSingleton_instance);
}


