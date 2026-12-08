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
// package org.allbinary.logic.string.regex.replace
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "J2SEUtil"
import "HashMap"
import "StdUtil"
import "StringMaker"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringUtil"
import "AppUrlGlobals"
import "URLGLOBALS"

public class Replace : JObject
{
public:
   LogUtil logUtil;
   J2SEUtil j2seUtil;
   JString REPLACERS_;
   JString ALL;
   JString FOUND_KEY;
   HashMap hashMap;

   void jfields_Replace()
   {
    this.logUtil = LogUtil_getInstance();
    this.j2seUtil = J2SEUtil_getInstance();
    this.REPLACERS_ = JR_lit("Replacers: ");
    this.ALL = JR_lit("all");
    this.FOUND_KEY = JR_lit("found key total: ");
   }
   Replace jinit_Replace_2_StringString(JString key, JString value)
   {
      StdUtil jtemp1;
      jinit_JObject_0();
      jfields_Replace();
      {
        jtemp1 = StdUtil_getInstance();
        this.hashMap = jtemp1.createHashMap();
        this.hashMap.put((void *)(((JString *) JR_arrayOfRef(1, key))), (void *)(((JString *) JR_arrayOfRef(1, value))));
      }
      return this;
   }
   Replace jinit_Replace_2_StringAStringA(JString * keys, JString * values)
   {
      StdUtil jtemp2;
      jinit_JObject_0();
      jfields_Replace();
      {
        jtemp2 = StdUtil_getInstance();
        this.hashMap = jtemp2.createHashMap();
        this.hashMap.put((void *)(keys), (void *)(values));
      }
      return this;
   }
   Replace jinit_Replace_1(HashMap hashMap)
   {
      jinit_JObject_0();
      jfields_Replace();
      {
        this.hashMap = hashMap;
      }
      return this;
   }
   virtual JString all(JString replace)
   {
        return this.upTo(replace, Integer_MIN_VALUE);
   }
   virtual JString upTo(JString replace, int total)
   {
      LogConfigTypeFactory jtemp3;
        StringMaker newStringBuffer;
        int totalNumberOfReplaces;
        JString * keys;
        JString * values;
        JObject * keyArray;
        int size;
        newStringBuffer = (StringMaker { }).jinit_StringMaker_0();
        totalNumberOfReplaces = 0;
        keys = null;
        values = null;
        keyArray = this.j2seUtil.getHashMapAsArray(this.hashMap);
        size = JR_len(keyArray);
        { int index2; for (index2 = 0; index2 < size; index2++) {
            int64 foundTotal;
            int index;
            JString nextKey;
            int end;
            JString nextSecondKey;
            int begin2;
            keys = ((JString *)(keyArray[index2]));
            values = ((JString *)(this.hashMap.get_((void *)(keys))));
            foundTotal = 0LL;
            index = 0;
            nextKey = null;
            end = 0;
            nextSecondKey = null;
            begin2 = 0;
            while (index < replace.length()) {
                int begin;
                begin = replace.indexOf_2(keys[0], index);
                if (begin != -1) {
                    foundTotal++;
                    if (foundTotal % 100LL == 0LL) {
                        JR_println(JR_ofString(JR_concat(JR_ofString(this.FOUND_KEY), JR_ofLong(foundTotal))));
                    }
                    nextKey = keys[0];
                    end = begin + nextKey.length();
                    newStringBuffer.delete_(0, newStringBuffer.length());
                    newStringBuffer.append(replace.substring_2(0, begin));
                    newStringBuffer.append(values[0]);
                    index = newStringBuffer.length();
                    newStringBuffer.append(replace.substring_2(end, replace.length()));
                    replace = newStringBuffer.toString();
                    if (JR_len(keys) > 1) {
                        nextSecondKey = keys[1];
                        begin2 = replace.indexOf_2(nextSecondKey, index);
                        if (begin2 != -1) {
                            int end2;
                            end2 = begin2 + nextSecondKey.length();
                            newStringBuffer.delete_(0, newStringBuffer.length());
                            newStringBuffer.append(replace.substring_2(0, begin2));
                            newStringBuffer.append(values[1]);
                            index = newStringBuffer.length();
                            newStringBuffer.append(replace.substring_2(end2, replace.length()));
                            replace = newStringBuffer.toString();
                        }
                    }
                    totalNumberOfReplaces++;
                    if (total != Integer_MIN_VALUE && totalNumberOfReplaces >= total) {
                        break;
                    }
                } else {
                    break;
                }
            }
        } }
        if (totalNumberOfReplaces > 0) {
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.REPLACE)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Total Number Of Replaces: ")), JR_ofInt(totalNumberOfReplaces)), this, this.ALL);
            }
        }
        return replace;
   }
   virtual JString line(JString replace)
   {
      LogConfigTypeFactory jtemp4;
        StringMaker newStringBuffer;
        int totalNumberOfReplaces;
        JString key;
        JString value;
        JObject * keyArray;
        int size;
        newStringBuffer = (StringMaker { }).jinit_StringMaker_0();
        totalNumberOfReplaces = 0;
        key = null;
        value = null;
        keyArray = this.j2seUtil.getHashMapAsArray(this.hashMap);
        size = JR_len(keyArray);
        { int index2; for (index2 = 0; index2 < size; index2++) {
            int index;
            key = ((JString)(keyArray[index2]));
            value = ((JString)(this.hashMap.get_(key)));
            index = 0;
            while (index < replace.length()) {
                int begin;
                newStringBuffer.delete_(0, newStringBuffer.length());
                begin = replace.indexOf_2(key, index);
                if (begin != -1) {
                    int end;
                    JR_println(JR_ofString(this.FOUND_KEY));
                    end = replace.indexOfChar_2(((uint16) '\n'), begin + key.length()) + 1;
                    if (end >= 0) {
                        newStringBuffer.append(replace.substring_2(0, begin));
                        index = newStringBuffer.length();
                        newStringBuffer.append(replace.substring_2(end, replace.length()));
                        replace = newStringBuffer.toString();
                        totalNumberOfReplaces++;
                    }
                } else {
                    break;
                }
            }
        } }
        jtemp4 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.REPLACE)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Total Number Of Replaces: ")), JR_ofInt(totalNumberOfReplaces)), this, this.ALL);
        }
        return replace;
   }
};


void Replace_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void Replace_main_(JString * args)
{
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            StringUtil stringUtil;
            AppUrlGlobals appUrlGlobals;
            JString testString;
            Replace replace;
            Replace replaceCat;
            stringUtil = StringUtil_getInstance();
            appUrlGlobals = (AppUrlGlobals { }).jinit_AppUrlGlobals_0();
            appUrlGlobals.setWebappPath(JR_lit("G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools"));
            URLGLOBALS_init(appUrlGlobals);
            testString = JR_lit("\"super gun\" big tank \"goodgunriflegun");
            replace = (Replace { }).jinit_Replace_2_StringString(JR_lit("gun"), JR_lit("abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz"));
            JR_println(JR_ofString(JR_concat(JR_ofString(JR_lit("Old String: ")), JR_ofString(testString))));
            testString = replace.all(testString);
            JR_println(JR_ofString(JR_concat(JR_ofString(JR_lit("New String: ")), JR_ofString(testString))));
            replaceCat = (Replace { }).jinit_Replace_2_StringString(JR_lit("abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz"), stringUtil.EMPTY_STRING);
            testString = replaceCat.all(testString);
            JR_println(JR_ofString(JR_concat(JR_ofString(JR_lit("New String: ")), JR_ofString(testString))));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
}


