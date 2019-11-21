![Logo](docs/images/CraterDogLogo.png)

### [Version 2.1.1](https://www.npmjs.com/package/bali-component-framework/v/2.1.1)
 * Fixed bugs in the language grammar for Bali Document Notation™ that allowed expressions to be used as values
 in structural components. The structural components cannot contain expressions since they are declarative and
 there is no virtual machine to evaluate them.

### [Version 2.1.0](https://www.npmjs.com/package/bali-component-framework/v/2.1.0)
 * Added language grammar support to the Bali Document Notation™ for the symbols `∞`, `π`, `φ`, and `τ`, the
 last being equivalent to the value of `2π` per the [Tau Manifesto](https://tauday.com/tau-manifesto). The new
 symbols map to the existing values defined for the language:
  * `∞`: `infinity`
  * `π`: `pi`
  * `φ`: `phi`
  * `τ`: `2 * pi`

### [Version 2.0.0](https://www.npmjs.com/package/bali-component-framework/v/2.0.0)
 * This is the first release of `v2` of the framework. The framework is ready for general use.
 * It's public interfaces should now be stable, though it is far from bug-free.
 * From here on out, a minor release (e.g. `v2.x`) should only add new functionality and bug fixes, it should
 not break existing code that uses it.
 * Each dot release (e.g. `v2.x.y`) will be for urgent bug fixes.
 * There will be `v2` releases for the rest of the Bali Nebula™ repositories that depend on the Bali Component
 Framework™ over the next few months.

NOTE: To view the release notes from `v1` of the framework, click [here](V1-Release-Notes).
