# lex-cognitive-immunology

**Level 3 Leaf Documentation**
- **Parent**: `/Users/miverso2/rubymine/legion/extensions-agentic/CLAUDE.md`
- **Gem**: `lex-cognitive-immunology`

## Purpose

Models the cognitive immune system as a defense against adversarial manipulation tactics. Threats are detected and optionally quarantined. Inoculation builds resistance against specific tactics. Antibodies provide targeted immunity. Inflammatory response is a temporary heightened alert state triggered by acute threats. Overall immunity is a composite of resistance and antibody coverage. Tracks vulnerability profile (which tactics have the least defense), threat history, and detects manipulation tactic patterns.

## Gem Info

| Field | Value |
|---|---|
| Gem name | `lex-cognitive-immunology` |
| Version | `0.1.0` |
| Namespace | `Legion::Extensions::CognitiveImmunology` |
| Ruby | `>= 3.4` |
| License | MIT |
| GitHub | https://github.com/LegionIO/lex-cognitive-immunology |

## File Structure

```
lib/legion/extensions/cognitive_immunology/
  cognitive_immunology.rb           # Top-level require
  version.rb                        # VERSION = '0.1.0'
  client.rb                         # Client class
  helpers/
    constants.rb                    # Manipulation tactics, resistance/immunity labels, threat labels
    threat.rb                       # Threat value object
    antibody.rb                     # Antibody value object
    immune_engine.rb                # Engine: threats, antibodies, resistance, inflammation
  runners/
    cognitive_immunology.rb         # Runner module
```

## Key Constants

| Constant | Value | Meaning |
|---|---|---|
| `DEFAULT_RESISTANCE` | 0.5 | Starting resistance level |
| `RESISTANCE_BOOST` | 0.1 | Resistance increase per inoculation |
| `MAX_THREATS` | 500 | Threat history cap |
| `MAX_ANTIBODIES` | 200 | Antibody cap |
| `MANIPULATION_TACTICS` | array | `[:social_engineering, :gaslighting, :false_urgency, :flattery, :appeal_to_authority, :scarcity, :reciprocity, :anchoring, :framing, :emotional_manipulation]` |
| `THREAT_LABELS` | hash | Labels for threat level magnitude |
| `IMMUNITY_LABELS` | hash | `immune` (0.8+) through `naive` |

## Helpers

### `Threat`

A detected adversarial input.

- `initialize(tactic:, domain:, content:, threat_level: 0.5, threat_id: nil)`
- `quarantine!` — marks threat as isolated
- `release!` — removes quarantine
- `quarantined?`, `neutralized?`
- `threat_label`
- `to_h`

### `Antibody`

A targeted counter-pattern for a specific manipulation tactic.

- `initialize(tactic:, immunity: 0.5, antibody_id: nil)`
- `strengthen!(amount)` — increases immunity
- `decay!(rate)` — decreases immunity
- `effective?`
- `to_h`

### `ImmuneEngine`

- `detect_threat(tactic:, domain:, content:, threat_level: 0.5)` — creates Threat; checks for antibody match; reduces effective threat_level if antibody exists; returns detection result with effective_level
- `quarantine_threat(threat_id:)` — isolates threat
- `release_threat(threat_id:)` — lifts quarantine
- `inoculate(tactic:, amount: RESISTANCE_BOOST)` — increases global resistance; returns before/after
- `create_antibody(tactic:, immunity: 0.5)` — creates targeted antibody for tactic
- `trigger_inflammatory_response(duration: 60)` — sets inflamed state with duration; heightened sensitivity to all threats during inflammation
- `resolve_inflammation` — clears inflamed state
- `scan_for_tactic(tactic:)` — returns all threats in history matching tactic
- `overall_immunity` — `resistance * 0.6 + antibody_coverage * 0.4`
- `vulnerability_report` — tactics with weakest antibody coverage
- `decay_all(rate: 0.02)` — decays all antibodies
- `prune_ineffective` — removes antibodies below effectiveness threshold

## Runners

**Module**: `Legion::Extensions::CognitiveImmunology::Runners::CognitiveImmunology`

| Method | Key Args | Returns |
|---|---|---|
| `detect_threat` | `tactic:`, `domain:`, `content:`, `threat_level: 0.5` | `{ success:, threat_id:, effective_level:, mitigated_by: }` |
| `quarantine_threat` | `threat_id:` | `{ success:, quarantined: }` |
| `release_threat` | `threat_id:` | `{ success:, released: }` |
| `inoculate` | `tactic:`, `amount: RESISTANCE_BOOST` | `{ success:, before:, after:, tactic: }` |
| `create_antibody` | `tactic:`, `immunity: 0.5` | `{ success:, antibody_id:, antibody: }` |
| `scan_for_tactic` | `tactic:` | `{ success:, threats: [...] }` |
| `trigger_inflammatory_response` | `duration: 60` | `{ success:, inflamed:, duration: }` |
| `resolve_inflammation` | — | `{ success:, resolved: }` |
| `overall_immunity` | — | `{ success:, immunity:, label: }` |
| `vulnerability_report` | — | `{ success:, vulnerabilities: [...] }` |
| `threat_history` | `limit: 50` | `{ success:, threats:, total: }` |
| `decay_all` | — | `{ success:, decayed: N }` |
| `prune_ineffective` | — | `{ success:, pruned: N }` |
| `immune_status` | — | `{ success:, report: }` |

Private: `immune_engine` — memoized `ImmuneEngine`. Logs via `log_debug` helper.

## Integration Points

- **`lex-cognitive-immune-response`**: Both model immunity, but immunology focuses on manipulation tactic detection and inflammatory states; immune-response focuses on structured antigen/antibody dynamics with vaccination and encounter tracking. Immunology's `inoculate` operates on global resistance; immune-response's `vaccinate` creates per-type antibodies.
- **`lex-cognitive-immune-memory`**: Immunology operates in real-time (detect, quarantine, inflame); immune-memory provides durable long-term recognition. Detected tactics in immunology can be used to `vaccinate` immune-memory for lasting recognition.
- **`lex-privatecore`**: PII stripping in `lex-privatecore` can be triggered when immunology detects a `:social_engineering` or `:gaslighting` tactic above a threshold. Both form layers of the agent's self-protection stack.

## Development Notes

- `trigger_inflammatory_response` sets a duration but does not auto-expire — `resolve_inflammation` must be called explicitly, or a maintenance actor must track elapsed time.
- `overall_immunity` = `resistance * 0.6 + antibody_coverage * 0.4`. Antibody coverage is the mean effective immunity across all antibodies. An agent with only inoculation (no antibodies) maxes out at `0.6 * resistance`.
- `scan_for_tactic` searches the full threat history, which can grow to MAX_THREATS=500. For performance, call with specific tactics rather than scanning all.
- In-memory only.

---

**Maintained By**: Matthew Iverson (@Esity)
