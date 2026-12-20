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
// package org.allbinary.game.score
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RecordComparator"
import "LogUtil"
import "ByteArrayInputStream"
import "DataInputStream"
import "CommonStrings"
import "EOFException"
import "IOException"

public class ScoreComparator : JObject
{
public:
   LogUtil logUtil;
   bool isHighestBest;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "RecordComparator") || JObject::jimplements(jname);
   }

   void jfields_ScoreComparator()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ScoreComparator jinit_ScoreComparator_1(bool isHighestBest)
   {
      jinit_JObject_0();
      jfields_ScoreComparator();
      {
        this.isHighestBest = isHighestBest;
      }
      return this;
   }
   virtual int64 getBestScore()
   {
        return (this.isHighestBest ? Long_MAX_VALUE : 0);
   }
   virtual int compare_2_byteAbyteA(char * recordOne, char * recordTwo)
   {
        ByteArrayInputStream byteArrayInputStreamOne;
        DataInputStream inputStreamOne;
        ByteArrayInputStream byteArrayInputStreamTwo;
        DataInputStream inputStreamTwo;
        int64 scoreOne;
        int64 scoreTwo;
        byteArrayInputStreamOne = (ByteArrayInputStream { }).jinit_ByteArrayInputStream_1((void *)(recordOne));
        inputStreamOne = (DataInputStream { }).jinit_DataInputStream_1(byteArrayInputStreamOne);
        byteArrayInputStreamTwo = (ByteArrayInputStream { }).jinit_ByteArrayInputStream_1((void *)(recordTwo));
        inputStreamTwo = (DataInputStream { }).jinit_DataInputStream_1(byteArrayInputStreamTwo);
        scoreOne = 0LL;
        scoreTwo = 0LL;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            inputStreamOne.readUTF();
            inputStreamTwo.readUTF();
            scoreOne = inputStreamOne.readLong();
            scoreTwo = inputStreamTwo.readLong();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(EOFException))) {
            EOFException e = (EOFException)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("compare"), e);
            }
            else if (JR_isA(jcaught1, class(IOException))) {
            IOException e = (IOException)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("compare"), e);
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("compare"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
        if (this.isHighestBest) {
            return this.getHighTooLow(scoreOne, scoreTwo);
        } else {
            return this.getLowTooHigh(scoreOne, scoreTwo);
        }
   }
   virtual int getHighTooLow(int64 scoreOne, int64 scoreTwo)
   {
        if (scoreOne > scoreTwo) {
            return (RecordComparator_jclinit(), RecordComparator_PRECEDES);
        } else if (scoreOne < scoreTwo) {
            return (RecordComparator_jclinit(), RecordComparator_FOLLOWS);
        } else {
            return (RecordComparator_jclinit(), RecordComparator_EQUIVALENT);
        }
   }
   virtual int getLowTooHigh(int64 scoreOne, int64 scoreTwo)
   {
        if (scoreOne < scoreTwo) {
            return (RecordComparator_jclinit(), RecordComparator_PRECEDES);
        } else if (scoreOne > scoreTwo) {
            return (RecordComparator_jclinit(), RecordComparator_FOLLOWS);
        } else {
            return (RecordComparator_jclinit(), RecordComparator_EQUIVALENT);
        }
   }
};


void ScoreComparator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


