// Generated Code Do Not Modify
// package org.allbinary.logic.string
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class StringMaker : JObject
{
public:
   uint16 * charArray;
   int currentLength;
   StringMaker jinit_StringMaker_0()
   {
      jinit_JObject_0();
      {
        this.charArray = ((uint16 *) JR_newArray(sizeof(uint16), 20));
      }
      return this;
   }
   virtual StringMaker append(JString string)
   {
        int stringLength;
        stringLength = string.length();
        this.ensureCapacity(this.currentLength + stringLength);
        string.getChars(0, stringLength, (void *)(this.charArray), this.currentLength);
        this.currentLength += stringLength;
        return this;
   }
   virtual StringMaker appendchar(uint16 c)
   {
      int jtemp1;
        this.ensureCapacity(this.currentLength + 1);
        jtemp1 = this.currentLength; this.currentLength++;
        this.charArray[JR_index((void *)(this.charArray), jtemp1)] = c;
        return this;
   }
   virtual StringMaker appendCharArray(uint16 * charArray, int start, int end)
   {
      int jtemp2;
        this.ensureCapacity(this.currentLength + (end - start));
        { int index; for (index = start; index < end; index++) {
            jtemp2 = this.currentLength; this.currentLength++;
            this.charArray[JR_index((void *)(this.charArray), jtemp2)] = charArray[JR_index((void *)(charArray), index)];
        } }
        return this;
   }
   virtual StringMaker appendbyte(char b)
   {
        this.append(JR_ofInt(b));
        return this;
   }
   virtual StringMaker appendshort(short b)
   {
        this.append(JR_ofInt(b));
        return this;
   }
   virtual StringMaker appendint(int i)
   {
        this.append(JR_ofInt(i));
        return this;
   }
   virtual StringMaker appendlong(int64 l)
   {
        this.append(JR_ofLong(l));
        return this;
   }
   virtual StringMaker appendfloat(float f)
   {
        this.append(JR_ofFloat(f));
        return this;
   }
   virtual StringMaker appendboolean(bool bool_)
   {
      int jtemp3;
      int jtemp4;
      int jtemp5;
      int jtemp6;
      int jtemp7;
      int jtemp8;
      int jtemp9;
      int jtemp10;
      int jtemp11;
        if (bool_) {
            this.ensureCapacity(this.currentLength + 4);
            jtemp8 = this.currentLength; this.currentLength++;
            this.charArray[JR_index((void *)(this.charArray), jtemp8)] = ((uint16) 't');
            jtemp9 = this.currentLength; this.currentLength++;
            this.charArray[JR_index((void *)(this.charArray), jtemp9)] = ((uint16) 'r');
            jtemp10 = this.currentLength; this.currentLength++;
            this.charArray[JR_index((void *)(this.charArray), jtemp10)] = ((uint16) 'u');
            jtemp11 = this.currentLength; this.currentLength++;
            this.charArray[JR_index((void *)(this.charArray), jtemp11)] = ((uint16) 'e');
        } else {
            this.ensureCapacity(this.currentLength + 5);
            jtemp3 = this.currentLength; this.currentLength++;
            this.charArray[JR_index((void *)(this.charArray), jtemp3)] = ((uint16) 'f');
            jtemp4 = this.currentLength; this.currentLength++;
            this.charArray[JR_index((void *)(this.charArray), jtemp4)] = ((uint16) 'a');
            jtemp5 = this.currentLength; this.currentLength++;
            this.charArray[JR_index((void *)(this.charArray), jtemp5)] = ((uint16) 'l');
            jtemp6 = this.currentLength; this.currentLength++;
            this.charArray[JR_index((void *)(this.charArray), jtemp6)] = ((uint16) 's');
            jtemp7 = this.currentLength; this.currentLength++;
            this.charArray[JR_index((void *)(this.charArray), jtemp7)] = ((uint16) 'e');
        }
        return this;
   }
   virtual void ensureCapacity(int minSize)
   {
        int oldCapacity;
        oldCapacity = JR_len(this.charArray);
        if (minSize > oldCapacity) {
            int newCapacity;
            uint16 * copy;
            int min;
            newCapacity = oldCapacity * 3;
            if (newCapacity < minSize) {
                newCapacity = minSize;
            }
            copy = ((uint16 *) JR_newArray(sizeof(uint16), newCapacity));
            min = this.min(JR_len(this.charArray), newCapacity);
            JR_arraycopy((void *)(this.charArray), 0, (void *)(copy), 0, min);
            this.charArray = copy;
        }
   }
   virtual int min(int value, int value2)
   {
        return ((value <= value2) ? value : value2);
   }
   virtual StringMaker delete_(int start, int end)
   {
        this.currentLength -= (end - start);
        return this;
   }
   virtual int length()
   {
        return this.currentLength;
   }
   virtual JString toString()
   {
        return JString_fromChars((void *)(this.charArray), 0, this.currentLength);
   }
};


void StringMaker_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


