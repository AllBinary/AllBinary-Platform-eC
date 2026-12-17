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
// package org.allbinary.logic.string.tokens
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringUtil"
import "TsUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "StdUtil"
import "ABHashtable"

public class Tokenizer : JObject
{
public:
   JString sep;
   JString endSep;

   void jfields_Tokenizer()
   {
      StringUtil jtemp1;
    jtemp1 = StringUtil_getInstance();
    this.endSep = jtemp1.EMPTY_STRING;
   }
   Tokenizer jinit_Tokenizer_1(JString sep)
   {
      TsUtil jtemp2;
      StringUtil jtemp3;
      jinit_JObject_0();
      jfields_Tokenizer();
      {
        jtemp3 = StringUtil_getInstance();
        jtemp2 = TsUtil_getInstance();
        if (jtemp2.compareTo(sep, jtemp3.EMPTY_STRING) == 0) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Sep provided is not valid")));
        }
        this.sep = sep;
      }
      return this;
   }
   virtual void setSep(JString sep)
   {
        this.sep = sep;
   }
   virtual void setEndSep(JString endSep)
   {
        this.endSep = endSep;
   }
   virtual BasicArrayList getInsideSep(JString string)
   {
        BasicArrayList tokenList;
        int index;
        int size;
        tokenList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        index = 0;
        size = string.length();
        while (index < size) {
            index = string.indexOf_2(this.sep, index);
            if (index != -1) {
                int end;
                end = string.indexOf_2(this.endSep, index + this.sep.length());
                if (end != -1) {
                    tokenList.add(string.substring_2(index + this.sep.length(), end - (this.endSep.length() - 1)));
                    index = end + this.endSep.length();
                } else {
                }
            } else {
                break;
            }
        }
        return tokenList;
   }
   virtual BasicArrayList getTokensFromString(JString string, BasicArrayList tokenVector)
   {
        int index;
        int end;
        index = 0;
        end = 0;
        while (index < string.length()) {
            end = string.indexOf_2(this.sep, index);
            if (end != -1) {
                tokenVector.add(string.substring_2(index, end));
                index = end + this.sep.length();
            } else {
                tokenVector.add(string.substring_2(index, string.length()));
                break;
            }
        }
        return tokenVector;
   }
   virtual ABHashtable getTokens(BasicArrayList stringVector)
   {
      StdUtil jtemp4;
      StringUtil jtemp5;
        ABHashtable tokenHashtable;
        JString string;
        int end;
        int size;
        jtemp4 = StdUtil_getInstance();
        tokenHashtable = jtemp4.createHashtable();
        jtemp5 = StringUtil_getInstance();
        string = jtemp5.EMPTY_STRING;
        end = 0;
        size = stringVector.size();
        { int index; for (index = 0; index < size; index++) {
            string = ((JString)(stringVector.objectArray[JR_index((void *)(stringVector.objectArray), index)]));
            end = string.indexOf_1(this.sep);
            if (end >= 0) {
                tokenHashtable.put(string.substring_2(0, end), string.substring_2(end + 1, string.length()));
            }
        } }
        return tokenHashtable;
   }
};


void Tokenizer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


