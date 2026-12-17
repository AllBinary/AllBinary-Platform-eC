// Generated Code Do Not Modify
// package org.allbinary.animation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListD"
import "BasicArrayList"
import "FixedPoint"
import "PGUtil"

public class PathParser : JObject
{
public:

   PathParser jinit_PathParser_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void PathParser_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JString * PathParser_tokenize(JString d)
{
        BasicArrayList tokens;
        StringBuffer sb;
        JString * res;
        tokens = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        sb = (StringBuffer { }).jinit_StringBuffer_0();
        { int i; for (i = 0; i < d.length(); i++) {
            uint16 c;
            c = d.charAt(i);
            if (c == ((uint16) ' ') || c == ((uint16) ',') || c == ((uint16) '\t') || c == ((uint16) '\n') || c == ((uint16) '\r')) {
                if (sb.length() > 0) {
                    tokens.add(sb.toString());
                    sb.setLength(0);
                }
            } else if (c == ((uint16) 'M') || c == ((uint16) 'm') || c == ((uint16) 'L') || c == ((uint16) 'l') || c == ((uint16) 'V') || c == ((uint16) 'v') || c == ((uint16) 'C') || c == ((uint16) 'c') || c == ((uint16) 'Z') || c == ((uint16) 'z')) {
                if (sb.length() > 0) {
                    tokens.add(sb.toString());
                    sb.setLength(0);
                }
                tokens.add(JR_ofChar(c));
            } else {
                sb.appendChar(c);
            }
        } }
        if (sb.length() > 0) {
            tokens.add(sb.toString());
        }
        res = ((JString *) JR_newArray(sizeof(JString), tokens.size()));
        tokens.toArrayType((void *)(res));
        return res;
}

int PathParser_parsePath(JString d, int * outX, int * outY, int maxPoints)
{
      int jtemp1;
      int jtemp2;
      int jtemp3;
      int jtemp4;
      int jtemp5;
      int jtemp6;
      int jtemp7;
      PGUtil jtemp8;
      int jtemp9;
      int jtemp10;
      int jtemp11;
      int jtemp12;
      int jtemp13;
      int jtemp14;
      int jtemp15;
      int jtemp16;
        JString * tokens;
        int * count;
        FixedPoint fixedPoint;
        int curX;
        int curY;
        int startX;
        int startY;
        int idx;
        tokens = (void *)(PathParser_tokenize(d));
        count = ((int *) JR_arrayOfInt(sizeof(int), 1, 0));
        fixedPoint = FixedPoint_getInstance();
        curX = 0;
        curY = 0;
        startX = 0;
        startY = 0;
        idx = 0;
        while (idx < JR_len(tokens)) {
            JString tok;
            uint16 cmd;
            jtemp1 = idx; idx++;
            tok = tokens[JR_index((void *)(tokens), jtemp1)];
            cmd = tok.charAt(0);
            if (cmd == ((uint16) 'M') || cmd == ((uint16) 'm')) {
                int x;
                int y;
                jtemp12 = idx; idx++;
                x = fixedPoint.toFixed_1_double(Double_parseDouble(tokens[JR_index((void *)(tokens), jtemp12)]));
                jtemp13 = idx; idx++;
                y = fixedPoint.toFixed_1_double(Double_parseDouble(tokens[JR_index((void *)(tokens), jtemp13)]));
                if (cmd == ((uint16) 'm')) {
                    x += curX;
                    y += curY;
                }
                curX = x;
                curY = y;
                startX = x;
                startY = y;
                outX[JR_index((void *)(outX), count[JR_index((void *)(count), 0)])] = curX;
                outY[JR_index((void *)(outY), count[JR_index((void *)(count), 0)])] = curY;
                count[JR_index((void *)(count), 0)]++;
            } else if (cmd == ((uint16) 'L') || cmd == ((uint16) 'l')) {
                int x;
                int y;
                jtemp10 = idx; idx++;
                x = fixedPoint.toFixed_1_double(Double_parseDouble(tokens[JR_index((void *)(tokens), jtemp10)]));
                jtemp11 = idx; idx++;
                y = fixedPoint.toFixed_1_double(Double_parseDouble(tokens[JR_index((void *)(tokens), jtemp11)]));
                if (cmd == ((uint16) 'l')) {
                    x += curX;
                    y += curY;
                }
                curX = x;
                curY = y;
                outX[JR_index((void *)(outX), count[JR_index((void *)(count), 0)])] = curX;
                outY[JR_index((void *)(outY), count[JR_index((void *)(count), 0)])] = curY;
                count[JR_index((void *)(count), 0)]++;
            } else if (cmd == ((uint16) 'V') || cmd == ((uint16) 'v')) {
                int y;
                jtemp9 = idx; idx++;
                y = fixedPoint.toFixed_1_double(Double_parseDouble(tokens[JR_index((void *)(tokens), jtemp9)]));
                if (cmd == ((uint16) 'v')) {
                    y += curY;
                }
                curY = y;
                outX[JR_index((void *)(outX), count[JR_index((void *)(count), 0)])] = curX;
                outY[JR_index((void *)(outY), count[JR_index((void *)(count), 0)])] = curY;
                count[JR_index((void *)(count), 0)]++;
            } else if (cmd == ((uint16) 'C') || cmd == ((uint16) 'c')) {
                int x1;
                int y1;
                int x2;
                int y2;
                int x3;
                int y3;
                jtemp2 = idx; idx++;
                x1 = fixedPoint.toFixed_1_double(Double_parseDouble(tokens[JR_index((void *)(tokens), jtemp2)]));
                jtemp3 = idx; idx++;
                y1 = fixedPoint.toFixed_1_double(Double_parseDouble(tokens[JR_index((void *)(tokens), jtemp3)]));
                jtemp4 = idx; idx++;
                x2 = fixedPoint.toFixed_1_double(Double_parseDouble(tokens[JR_index((void *)(tokens), jtemp4)]));
                jtemp5 = idx; idx++;
                y2 = fixedPoint.toFixed_1_double(Double_parseDouble(tokens[JR_index((void *)(tokens), jtemp5)]));
                jtemp6 = idx; idx++;
                x3 = fixedPoint.toFixed_1_double(Double_parseDouble(tokens[JR_index((void *)(tokens), jtemp6)]));
                jtemp7 = idx; idx++;
                y3 = fixedPoint.toFixed_1_double(Double_parseDouble(tokens[JR_index((void *)(tokens), jtemp7)]));
                if (cmd == ((uint16) 'c')) {
                    x1 += curX;
                    y1 += curY;
                    x2 += curX;
                    y2 += curY;
                    x3 += curX;
                    y3 += curY;
                }
                jtemp8 = PGUtil_getInstance();
                jtemp8.flattenCubicBezier(curX, curY, x1, y1, x2, y2, x3, y3, (void *)(outX), (void *)(outY), (void *)(count), maxPoints);
                curX = x3;
                curY = y3;
            } else if (cmd == ((uint16) 'Z') || cmd == ((uint16) 'z')) {
                curX = startX;
                curY = startY;
                outX[JR_index((void *)(outX), count[JR_index((void *)(count), 0)])] = curX;
                outY[JR_index((void *)(outY), count[JR_index((void *)(count), 0)])] = curY;
                count[JR_index((void *)(count), 0)]++;
            }
            while (idx < JR_len(tokens) && !PathParser_isCommand(tokens[JR_index((void *)(tokens), idx)])) {
                if (cmd == ((uint16) 'M') || cmd == ((uint16) 'm') || cmd == ((uint16) 'L') || cmd == ((uint16) 'l')) {
                    int x;
                    int y;
                    jtemp15 = idx; idx++;
                    x = fixedPoint.toFixed_1_double(Double_parseDouble(tokens[JR_index((void *)(tokens), jtemp15)]));
                    jtemp16 = idx; idx++;
                    y = fixedPoint.toFixed_1_double(Double_parseDouble(tokens[JR_index((void *)(tokens), jtemp16)]));
                    if (cmd == ((uint16) 'm') || cmd == ((uint16) 'l')) {
                        x += curX;
                        y += curY;
                    }
                    curX = x;
                    curY = y;
                    outX[JR_index((void *)(outX), count[JR_index((void *)(count), 0)])] = curX;
                    outY[JR_index((void *)(outY), count[JR_index((void *)(count), 0)])] = curY;
                    count[JR_index((void *)(count), 0)]++;
                } else if (cmd == ((uint16) 'V') || cmd == ((uint16) 'v')) {
                    int y;
                    jtemp14 = idx; idx++;
                    y = fixedPoint.toFixed_1_double(Double_parseDouble(tokens[JR_index((void *)(tokens), jtemp14)]));
                    if (cmd == ((uint16) 'v')) {
                        y += curY;
                    }
                    curY = y;
                    outX[JR_index((void *)(outX), count[JR_index((void *)(count), 0)])] = curX;
                    outY[JR_index((void *)(outY), count[JR_index((void *)(count), 0)])] = curY;
                    count[JR_index((void *)(count), 0)]++;
                }
            }
        }
        return count[JR_index((void *)(count), 0)];
}

bool PathParser_isCommand(JString tok)
{
        uint16 c;
        c = tok.charAt(0);
        return JR_lit("MmLlVvCcZz").indexOfChar_1(c) >= 0;
}


