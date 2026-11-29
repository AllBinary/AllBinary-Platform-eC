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
import "BasicArrayListD"
import "BasicArrayList"
import "CommonPhoneStrings"
import "CommonSeps"
import "AbPathData"
import "HashSet"
import "Tokenizer"
import "Replace"

public class UniqueTokens : JObject
{
public:
   BasicArrayList specialCharacters;

   void jfields_UniqueTokens()
   {
    this.specialCharacters = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   UniqueTokens jinit_UniqueTokens_0()
   {
      CommonPhoneStrings jtemp1;
      CommonSeps jtemp2;
      CommonPhoneStrings jtemp3;
      AbPathData jtemp4;
      jinit_JObject_0();
      jfields_UniqueTokens();
      {
        this.specialCharacters.add(JR_lit("!"));
        this.specialCharacters.add(JR_lit("@"));
        jtemp1 = CommonPhoneStrings_getInstance();
        this.specialCharacters.add(jtemp1.POUND);
        this.specialCharacters.add(JR_lit("$"));
        this.specialCharacters.add(JR_lit("%"));
        this.specialCharacters.add(JR_lit("^"));
        jtemp2 = CommonSeps_getInstance();
        this.specialCharacters.add(jtemp2.AMPERSAND);
        jtemp3 = CommonPhoneStrings_getInstance();
        this.specialCharacters.add(jtemp3.STAR);
        this.specialCharacters.add(JR_lit("("));
        this.specialCharacters.add(JR_lit(")"));
        this.specialCharacters.add(JR_lit("-"));
        this.specialCharacters.add(JR_lit("_"));
        this.specialCharacters.add(JR_lit("+"));
        this.specialCharacters.add(JR_lit("="));
        this.specialCharacters.add(JR_lit("\\"));
        this.specialCharacters.add(JR_lit("|"));
        jtemp4 = AbPathData_getInstance();
        this.specialCharacters.add(jtemp4.EXTENSION_SEP);
        this.specialCharacters.add(JR_lit(","));
        this.specialCharacters.add(JR_lit("<"));
        this.specialCharacters.add(JR_lit(">"));
        this.specialCharacters.add(JR_lit("?"));
        this.specialCharacters.add(JR_lit("/"));
        this.specialCharacters.add(JR_lit("~"));
        this.specialCharacters.add(JR_lit("`"));
      }
      return this;
   }
   virtual HashSet getWhithoutDashesAndSkipNumberOnlyTokens(BasicArrayList stringVector)
   {
      Replace jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            HashSet hashSet;
            int index;
            CommonSeps commonSeps;
            hashSet = (HashSet { }).jinit_HashSet_0();
            index = 0;
            commonSeps = CommonSeps_getInstance();
            while (index < stringVector.size()) {
                JString keywords;
                Tokenizer tokenizer;
                BasicArrayList keywordVector;
                keywords = ((JString)(stringVector.get_(index)));
                tokenizer = (Tokenizer { }).jinit_Tokenizer_1(commonSeps.COMMA);
                keywordVector = tokenizer.getTokensFromString(keywords, (BasicArrayListD { }).jinit_BasicArrayListD_0());
                { int forIndex; for (forIndex = 0; forIndex < keywordVector.size(); forIndex++) {
                    JString cleanString;
                    cleanString = ((JString)(keywordVector.get_(forIndex)));
                    cleanString = cleanString.trim();
                    if (cleanString.indexOfChar_1(((uint16) '-')) != -1) {
                        jtemp5 = (Replace { }).jinit_Replace_2_StringString(JR_lit("-"), commonSeps.SPACE);
                    cleanString = jtemp5.all(cleanString);
                    }
                    hashSet.add(cleanString);
                    if (cleanString.indexOfChar_1(((uint16) ' ')) != -1) {
                        Tokenizer spaceTokenizer;
                        BasicArrayList subKeywordVector;
                        spaceTokenizer = (Tokenizer { }).jinit_Tokenizer_1(commonSeps.SPACE);
                        subKeywordVector = spaceTokenizer.getTokensFromString(cleanString, (BasicArrayListD { }).jinit_BasicArrayListD_0());
                        { int spaceIndex; for (spaceIndex = 0; spaceIndex < subKeywordVector.size(); spaceIndex++) {
                            JString subCleanString;
                            subCleanString = ((JString)(subKeywordVector.get_(spaceIndex)));
                            if (!this.isSpecialCharacter(subCleanString) && !this.numberOnly(subCleanString)) {
                                hashSet.add(subCleanString);
                            }
                        } }
                    }
                } }
                index++;
            }
            { HashSet jreturnValue = hashSet; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   bool numberOnly(JString subCleaningString)
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            Integer_parseInt_1(subCleaningString);
            { bool jreturnValue = true; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(NumberFormatException))) {
            NumberFormatException e = (NumberFormatException)jcaught2;
            return false;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   bool isSpecialCharacter(JString subCleaningString)
   {
        { int index; for (index = 0; index < this.specialCharacters.size(); index++) {
            if (subCleaningString.compareTo(((JString)(this.specialCharacters.get_(index)))) == 0) {
                return true;
            }
        } }
        return false;
   }
};


void UniqueTokens_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


