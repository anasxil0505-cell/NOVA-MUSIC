package com.novamusic.app

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp

private val Background = Color(0xFF10110F)
private val Panel = Color(0xFF1B1D19)
private val Lime = Color(0xFFB7F34A)

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent { NovaMusicScreen() }
    }
}

@Composable
fun NovaMusicScreen() {
    var isPlaying by remember { mutableStateOf(false) }
    var selectedTab by remember { mutableStateOf("الرئيسية") }

    MaterialTheme {
        Surface(
            modifier = Modifier.fillMaxSize(),
            color = Background
        ) {
            Column(
                modifier = Modifier
                    .fillMaxSize()
                    .padding(22.dp),
                horizontalAlignment = Alignment.End
            ) {
                Text(
                    text = "NOVA MUSIC",
                    color = Lime,
                    fontSize = 29.sp,
                    fontWeight = FontWeight.Black
                )
                Text(
                    text = "الموسيقى ديالك، فين ما كنت",
                    color = Color.LightGray,
                    fontSize = 14.sp
                )

                Spacer(Modifier.height(34.dp))

                Text(
                    text = "مرحبا بك 👋",
                    color = Color.White,
                    fontSize = 25.sp,
                    fontWeight = FontWeight.Bold
                )
                Text(
                    text = "اكتشف واستمتع بالموسيقى المفضلة عندك",
                    color = Color.Gray,
                    fontSize = 14.sp
                )

                Spacer(Modifier.height(28.dp))

                Column(
                    modifier = Modifier
                        .fillMaxWidth()
                        .background(Panel, RoundedCornerShape(24.dp))
                        .padding(20.dp),
                    horizontalAlignment = Alignment.End
                ) {
                    Text("يتم التشغيل الآن", color = Lime, fontSize = 13.sp)
                    Spacer(Modifier.height(10.dp))
                    Text("لم تختر أي أغنية بعد", color = Color.White, fontSize = 19.sp)
                    Text("أضف أغانيك للبدء", color = Color.Gray, fontSize = 13.sp)
                    Spacer(Modifier.height(18.dp))
                    Button(
                        onClick = { isPlaying = !isPlaying },
                        colors = ButtonDefaults.buttonColors(
                            containerColor = Lime,
                            contentColor = Color.Black
                        )
                    ) {
                        Text(if (isPlaying) "إيقاف مؤقت" else "تشغيل")
                    }
                }

                Spacer(Modifier.height(26.dp))

                Text("مكتبتك", color = Color.White, fontSize = 20.sp, fontWeight = FontWeight.Bold)
                Spacer(Modifier.height(12.dp))
                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.spacedBy(10.dp)
                ) {
                    listOf("الأغاني", "المفضلة", "التنزيلات").forEach { item ->
                        Button(
                            onClick = { selectedTab = item },
                            colors = ButtonDefaults.buttonColors(
                                containerColor = if (selectedTab == item) Lime else Panel,
                                contentColor = if (selectedTab == item) Color.Black else Color.White
                            )
                        ) {
                            Text(item)
                        }
                    }
                }
                Spacer(Modifier.height(12.dp))
                Text("القسم المحدد: $selectedTab", color = Color.Gray, fontSize = 13.sp)
                Spacer(Modifier.weight(1f))
                Text(
                    text = "NOVA MUSIC  •  الإصدار الأولي",
                    color = Color.DarkGray,
                    fontSize = 11.sp
                )
            }
        }
    }
}
