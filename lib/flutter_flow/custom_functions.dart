import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import '/backend/schema/structs/index.dart';
import '/auth/firebase_auth/auth_util.dart';

String generatePDF(ConsultationRecord consultation) {
  val(dynamic v, String placeholder) {
    if (v == null) return placeholder;
    if (v is String && v.trim().isEmpty) return placeholder;
    return v.toString();
  }

  final notes = val(consultation.notes, "No notes provided");
  final diagnosis = val(consultation.diagnostic, "No diagnosis specified");
  final date = val(consultation.dateConsultation, "Unknown date");

  return '''
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Consultation Report</title>

<style>
body{
  font-family: Arial, Helvetica, sans-serif;
  background:#f5f7fa;
  padding:40px;
}

.container{
  max-width:800px;
  margin:auto;
  background:white;
  padding:35px;
  border-radius:10px;
  box-shadow:0 4px 10px rgba(0,0,0,0.08);
}

.header{
  border-bottom:2px solid #e5e5e5;
  padding-bottom:15px;
  margin-bottom:25px;
}

.title{
  font-size:28px;
  font-weight:bold;
  color:#2c3e50;
}

.subtitle{
  color:#7f8c8d;
  margin-top:5px;
}

.section{
  margin-top:25px;
}

.section-title{
  font-size:18px;
  font-weight:bold;
  color:#34495e;
  margin-bottom:10px;
}

.box{
  background:#fafafa;
  border:1px solid #eaeaea;
  padding:15px;
  border-radius:6px;
  line-height:1.6;
}

.info{
  margin-top:15px;
  font-size:14px;
}

.label{
  font-weight:bold;
  color:#555;
}

.footer{
  margin-top:40px;
  text-align:center;
  font-size:12px;
  color:#999;
  border-top:1px solid #eee;
  padding-top:15px;
}
</style>

</head>

<body>

<div class="container">

<div class="header">
<div class="title">Medical Consultation Report</div>
<div class="subtitle">Official consultation document</div>
</div>

<div class="info">
<span class="label">Consultation Date:</span> $date
</div>

<div class="section">
<div class="section-title">Diagnosis</div>
<div class="box">
$diagnosis
</div>
</div>

<div class="section">
<div class="section-title">Doctor Notes</div>
<div class="box">
$notes
</div>
</div>

<div class="footer">
This document summarizes the medical consultation and is generated electronically.
</div>

</div>

</body>
</html>
''';
}

String generateStats(List<EtatsRecord> etats) {
  if (etats.isEmpty) {
    return "";
  }

  // Sort by date
  etats.sort((a, b) => a.dateReleve!.compareTo(b.dateReleve!));

  List<String> labels = [];
  List<double> temps = [];

  for (var e in etats) {
    if (e.dateReleve != null && e.temperature != null) {
      labels.add("${e.dateReleve!.day}/${e.dateReleve!.month}");
      temps.add(e.temperature);
    }
  }

  String chartConfig = '''
{
  type: 'line',
  data: {
    labels: ${labels.map((e) => "'$e'").toList()},
    datasets: [{
      label: 'Temperature',
      data: $temps,
      fill: false,
      borderColor: 'red',
      tension: 0.3
    }]
  },
  options: {
    plugins: {
      legend: { display: true }
    },
    scales: {
      y: {
        title: {
          display: true,
          text: 'Temperature °C'
        }
      },
      x: {
        title: {
          display: true,
          text: 'Date'
        }
      }
    }
  }
}
''';

  final encoded = Uri.encodeComponent(chartConfig);

  return "https://quickchart.io/chart?bkg=white&c=$encoded";
}

int? calculate(List<FoodEntriesRecord>? repas) {
  if (repas == null || repas.isEmpty) {
    return 0;
  }

  final now = DateTime.now();
  int totalCalories = 0;

  for (var r in repas) {
    if (r.date != null && r.calories != null) {
      if (r.date!.year == now.year &&
          r.date!.month == now.month &&
          r.date!.day == now.day) {
        totalCalories += r.calories!;
      }
    }
  }

  return totalCalories;
}
